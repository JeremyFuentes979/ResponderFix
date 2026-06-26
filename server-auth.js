import { useState } from 'react';
import crypto from 'crypto';

export default function authRoutes(app, dbQuery) {

  // POST /api/auth/register
  app.post('/api/auth/register', express.json(), (req, res) => {
    const { email, password, name, department_name, department_type, fdid, state } = req.body;

    if (!email || !password || !name) {
      return res.status(400).json({ error: 'Email, password, and name are required.' });
    }

    // Check if email already exists
    const existing = dbQuery(`SELECT id FROM users WHERE email = '${email.replace(/'/g, "''")}'`);
    if (existing.length > 0) {
      return res.status(409).json({ error: 'An account with this email already exists.' });
    }

    // Simple hash (not production-grade but functional for demo)
    const hash = crypto.createHash('sha256').update(password).digest('hex');
    const token = crypto.randomBytes(32).toString('hex');
    const userId = `user-${Date.now()}-${Math.random().toString(36).substr(2, 9)}`;
    const emailDomain = email.split('@')[1]?.toLowerCase() || '';

    // Determine verification tier based on email domain
    let verificationTier = 0;
    let verificationStatus = 'pending';

    if (emailDomain === 'gov' || emailDomain.endsWith('.gov') || emailDomain === 'mil' || emailDomain.endsWith('.mil')) {
      verificationTier = 1;
      verificationStatus = 'verified'; // Tier 1: Auto-verified
    } else if (fdid && state) {
      verificationTier = 2;
      verificationStatus = 'pending_fdid'; // Needs FDID verification
    } else {
      verificationTier = 3;
      verificationStatus = 'pending_docs'; // Needs manual verification
    }

    dbQuery(`INSERT INTO users (id, email, password, name, department_name, department_type, fdid, state, email_domain, email_verified, verification_tier, verification_status, token) VALUES (
      '${userId}',
      '${email.replace(/'/g, "''")}',
      '${hash}',
      '${name.replace(/'/g, "''")}',
      '${(department_name || '').replace(/'/g, "''")}',
      '${(department_type || '').replace(/'/g, "''")}',
      '${(fdid || '').replace(/'/g, "''")}',
      '${(state || '').replace(/'/g, "''")}',
      '${emailDomain}',
      ${verificationTier === 1 ? 1 : 0},
      ${verificationTier},
      '${verificationStatus}',
      '${token}'
    )`);

    res.status(201).json({
      id: userId,
      email,
      name,
      department_name,
      verification_tier: verificationTier,
      verification_status: verificationStatus,
      token
    });
  });

  // POST /api/auth/login
  app.post('/api/auth/login', express.json(), (req, res) => {
    const { email, password } = req.body;

    if (!email || !password) {
      return res.status(400).json({ error: 'Email and password are required.' });
    }

    const hash = crypto.createHash('sha256').update(password).digest('hex');
    const users = dbQuery(`SELECT * FROM users WHERE email = '${email.replace(/'/g, "''")}' AND password = '${hash}'`);

    if (users.length === 0) {
      return res.status(401).json({ error: 'Invalid email or password.' });
    }

    const user = users[0];
    // Generate new token on login
    const token = crypto.randomBytes(32).toString('hex');
    dbQuery(`UPDATE users SET token = '${token}' WHERE id = '${user.id}'`);

    res.json({
      id: user.id,
      email: user.email,
      name: user.name,
      department_name: user.department_name,
      verification_tier: user.verification_tier,
      verification_status: user.verification_status,
      token
    });
  });

  // Middleware to verify auth token
  function requireAuth(req, res, next) {
    const authHeader = req.headers.authorization;
    const token = authHeader?.startsWith('Bearer ') ? authHeader.slice(7) : req.query.token;

    if (!token) {
      return res.status(401).json({ error: 'Authentication required.' });
    }

    const users = dbQuery(`SELECT * FROM users WHERE token = '${token}'`);
    if (users.length === 0) {
      return res.status(401).json({ error: 'Invalid or expired token.' });
    }

    req.user = users[0];
    next();
  }

  // GET /api/auth/me — get current user
  app.get('/api/auth/me', requireAuth, (req, res) => {
    res.json({
      id: req.user.id,
      email: req.user.email,
      name: req.user.name,
      department_name: req.user.department_name,
      department_type: req.user.department_type,
      fdid: req.user.fdid,
      state: req.user.state,
      email_verified: req.user.email_verified,
      verification_tier: req.user.verification_tier,
      verification_status: req.user.verification_status
    });
  });

  // POST /api/auth/logout
  app.post('/api/auth/logout', requireAuth, (req, res) => {
    dbQuery(`UPDATE users SET token = '' WHERE id = '${req.user.id}'`);
    res.json({ message: 'Logged out successfully.' });
  });

  return { requireAuth };
}