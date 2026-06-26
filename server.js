import express from 'express';
import crypto from 'crypto';
import { execSync } from 'child_process';

const app = express();
const PORT = 8000;

app.use(express.json());

function dbQuery(sql) {
  try {
    const output = execSync(`team-db "${sql.replace(/"/g, '\\"')}"`, {
      encoding: 'utf-8',
      timeout: 10000
    });
    return JSON.parse(output);
  } catch (err) {
    console.error('DB Error:', err.message);
    return [];
  }
}

// ===== AUTHENTICATION =====

function requireAuth(req, res, next) {
  const authHeader = req.headers.authorization;
  const token = authHeader?.startsWith('Bearer ') ? authHeader.slice(7) : req.query.token;
  if (!token) return res.status(401).json({ error: 'Authentication required.' });
  const users = dbQuery(`SELECT * FROM users WHERE token = '${token}'`);
  if (users.length === 0) return res.status(401).json({ error: 'Invalid or expired token.' });
  req.user = users[0];
  next();
}

function determineVerificationTier(email, fdid, state) {
  const domain = email.split('@')[1]?.toLowerCase() || '';
  if (domain.endsWith('.gov') || domain.endsWith('.mil')) {
    return { tier: 1, status: 'verified', emailVerified: 1 };
  }
  if (fdid && state) {
    return { tier: 2, status: 'pending_fdid', emailVerified: 0 };
  }
  return { tier: 3, status: 'pending_docs', emailVerified: 0 };
}

app.post('/api/auth/register', (req, res) => {
  const { email, password, name, department_name, department_type, fdid, state } = req.body;
  if (!email || !password || !name) {
    return res.status(400).json({ error: 'Email, password, and name are required.' });
  }
  const existing = dbQuery(`SELECT id FROM users WHERE email = '${email.replace(/'/g, "''")}'`);
  if (existing.length > 0) {
    return res.status(409).json({ error: 'An account with this email already exists.' });
  }
  const hash = crypto.createHash('sha256').update(password).digest('hex');
  const token = crypto.randomBytes(32).toString('hex');
  const userId = `user-${Date.now()}-${Math.random().toString(36).substr(2, 9)}`;
  const verification = determineVerificationTier(email, fdid, state);

  dbQuery(`INSERT INTO users (id, email, password, name, department_name, department_type, fdid, state, email_domain, email_verified, verification_tier, verification_status, token) VALUES (
    '${userId}',
    '${email.replace(/'/g, "''")}',
    '${hash}',
    '${name.replace(/'/g, "''")}',
    '${(department_name || '').replace(/'/g, "''")}',
    '${(department_type || '').replace(/'/g, "''")}',
    '${(fdid || '').replace(/'/g, "''")}',
    '${(state || '').replace(/'/g, "''")}',
    '${email.split('@')[1] || ''}',
    ${verification.emailVerified},
    ${verification.tier},
    '${verification.status}',
    '${token}'
  )`);

  res.status(201).json({
    id: userId, email, name, department_name,
    verification_tier: verification.tier,
    verification_status: verification.status,
    token
  });
});

app.post('/api/auth/login', (req, res) => {
  const { email, password } = req.body;
  if (!email || !password) return res.status(400).json({ error: 'Email and password are required.' });
  const hash = crypto.createHash('sha256').update(password).digest('hex');
  const users = dbQuery(`SELECT * FROM users WHERE email = '${email.replace(/'/g, "''")}' AND password = '${hash}'`);
  if (users.length === 0) return res.status(401).json({ error: 'Invalid email or password.' });
  const user = users[0];
  const token = crypto.randomBytes(32).toString('hex');
  dbQuery(`UPDATE users SET token = '${token}' WHERE id = '${user.id}'`);
  res.json({
    id: user.id, email: user.email, name: user.name,
    department_name: user.department_name,
    department_type: user.department_type,
    fdid: user.fdid, state: user.state,
    verification_tier: user.verification_tier,
    verification_status: user.verification_status,
    token
  });
});

app.get('/api/auth/me', requireAuth, (req, res) => {
  res.json({
    id: req.user.id, email: req.user.email, name: req.user.name,
    department_name: req.user.department_name,
    department_type: req.user.department_type,
    fdid: req.user.fdid, state: req.user.state,
    email_verified: req.user.email_verified,
    verification_tier: req.user.verification_tier,
    verification_status: req.user.verification_status
  });
});

app.post('/api/auth/logout', requireAuth, (req, res) => {
  dbQuery(`UPDATE users SET token = '' WHERE id = '${req.user.id}'`);
  res.json({ message: 'Logged out successfully.' });
});

// GET /api/agencies — list agencies (used by review form)
app.get('/api/agencies', (req, res) => {
  const agencies = dbQuery("SELECT id, name, type, location_city, location_state FROM agencies ORDER BY name");
  res.json(agencies);
});

// ===== PUBLIC API =====

app.get('/api/stats', (req, res) => {
  const techs = dbQuery("SELECT COUNT(*) as count FROM technicians");
  const agencies = dbQuery("SELECT COUNT(*) as count FROM agencies");
  const reviews = dbQuery("SELECT COUNT(*) as count FROM reviews");
  const users = dbQuery("SELECT COUNT(*) as count FROM users");
  res.json({
    techs: techs[0]?.count || 0,
    agencies: agencies[0]?.count || 0,
    reviews: reviews[0]?.count || 0,
    users: users[0]?.count || 0
  });
});

app.get('/api/technicians', (req, res) => {
  const { search, specialty } = req.query;
  let finalSql = `SELECT t.id, t.name, t.location_city, t.location_state, t.is_mobile, t.shop_name, t.bio, t.verified FROM technicians t`;
  if (search && !specialty) {
    finalSql += ` WHERE (LOWER(t.name) LIKE '%${search.toLowerCase()}%' OR LOWER(t.location_city) LIKE '%${search.toLowerCase()}%' OR LOWER(COALESCE(t.shop_name, '')) LIKE '%${search.toLowerCase()}%')`;
  } else if (specialty && !search) {
    finalSql = `SELECT DISTINCT t.id, t.name, t.location_city, t.location_state, t.is_mobile, t.shop_name, t.bio, t.verified FROM technicians t JOIN specialties s ON s.technician_id = t.id WHERE LOWER(s.specialty_name) LIKE '%${specialty.toLowerCase()}%'`;
  } else if (search && specialty) {
    finalSql = `SELECT DISTINCT t.id, t.name, t.location_city, t.location_state, t.is_mobile, t.shop_name, t.bio, t.verified FROM technicians t JOIN specialties s ON s.technician_id = t.id WHERE (LOWER(t.name) LIKE '%${search.toLowerCase()}%' OR LOWER(t.location_city) LIKE '%${search.toLowerCase()}%' OR LOWER(COALESCE(t.shop_name, '')) LIKE '%${search.toLowerCase()}%') AND LOWER(s.specialty_name) LIKE '%${specialty.toLowerCase()}%'`;
  }
  finalSql += ' ORDER BY t.name';
  const technicians = dbQuery(finalSql);
  const result = technicians.map(t => {
    const specialties = dbQuery(`SELECT specialty_name FROM specialties WHERE technician_id = '${t.id}' ORDER BY specialty_name`);
    const certCount = dbQuery(`SELECT COUNT(*) as count FROM certifications WHERE technician_id = '${t.id}'`);
    const avgRating = dbQuery(`SELECT COALESCE(AVG(rating), 0) as avg_rating, COUNT(*) as review_count FROM reviews WHERE technician_id = '${t.id}'`);
    return { ...t, specialties: specialties.map(s => s.specialty_name), certifications_count: certCount[0]?.count || 0, rating: Math.round(avgRating[0]?.avg_rating * 10) / 10 || 0, review_count: avgRating[0]?.review_count || 0 };
  });
  res.json(result);
});

app.get('/api/technicians/:id', (req, res) => {
  const { id } = req.params;
  const techs = dbQuery(`SELECT * FROM technicians WHERE id = '${id}'`);
  if (techs.length === 0) return res.status(404).json({ error: 'Technician not found' });
  const tech = techs[0];
  const specialties = dbQuery(`SELECT specialty_name, years_experience FROM specialties WHERE technician_id = '${id}' ORDER BY specialty_name`);
  const certifications = dbQuery(`SELECT certification_name, issuing_body, certification_number, issued_date, expiry_date, verified FROM certifications WHERE technician_id = '${id}' ORDER BY certification_name`);
  const reviews = dbQuery(`SELECT r.rating, r.review_text, r.work_description, r.created_at, a.name as agency_name FROM reviews r JOIN agencies a ON a.id = r.agency_id WHERE r.technician_id = '${id}' ORDER BY r.created_at DESC`);
  res.json({ ...tech, specialties, certifications, reviews });
});

app.get('/api/specialties', (req, res) => {
  const specialties = dbQuery("SELECT DISTINCT specialty_name FROM specialties ORDER BY specialty_name");
  res.json(specialties.map(s => s.specialty_name));
});

app.post('/api/reviews', (req, res) => {
  const { technician_id, agency_name, rating, review_text, work_description } = req.body;
  if (!technician_id || !agency_name || !rating || !review_text) {
    return res.status(400).json({ error: 'Missing required fields: technician_id, agency_name, rating, review_text' });
  }
  if (rating < 1 || rating > 5) return res.status(400).json({ error: 'Rating must be between 1 and 5' });
  const tech = dbQuery(`SELECT id FROM technicians WHERE id = '${technician_id}'`);
  if (tech.length === 0) return res.status(404).json({ error: 'Technician not found' });
  let agencies = dbQuery(`SELECT id FROM agencies WHERE name = '${agency_name.replace(/'/g, "''")}'`);
  let agencyId;
  if (agencies.length > 0) {
    agencyId = agencies[0].id;
  } else {
    const newId = `agency-${Date.now()}-${Math.random().toString(36).substr(2, 9)}`;
    dbQuery(`INSERT INTO agencies (id, name) VALUES ('${newId}', '${agency_name.replace(/'/g, "''")}')`);
    agencyId = newId;
  }
  const reviewId = `review-${Date.now()}-${Math.random().toString(36).substr(2, 9)}`;
  dbQuery(`INSERT INTO reviews (id, technician_id, agency_id, rating, review_text, work_description) VALUES ('${reviewId}', '${technician_id}', '${agencyId}', ${rating}, '${review_text.replace(/'/g, "''")}', '${(work_description || '').replace(/'/g, "''")}')`);
  const newReview = dbQuery(`SELECT r.id, r.rating, r.review_text, r.work_description, r.created_at, a.name as agency_name FROM reviews r JOIN agencies a ON a.id = r.agency_id WHERE r.id = '${reviewId}'`);
  res.status(201).json(newReview[0]);
});

app.listen(PORT, '127.0.0.1', () => {
  console.log(`API server running on http://127.0.0.1:${PORT}`);
});