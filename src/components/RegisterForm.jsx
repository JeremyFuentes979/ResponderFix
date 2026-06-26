import { useState } from 'react';

export default function RegisterForm({ onRegister, onSwitchToLogin }) {
  const [form, setForm] = useState({
    name: '', email: '', password: '', confirmPassword: '',
    department_name: '', department_type: 'Fire', fdid: '', state: ''
  });
  const [error, setError] = useState('');
  const [loading, setLoading] = useState(false);

  function update(field, value) {
    setForm(prev => ({ ...prev, [field]: value }));
  }

  async function handleSubmit(e) {
    e.preventDefault();
    setError('');

    if (form.password !== form.confirmPassword) {
      setError('Passwords do not match.');
      return;
    }
    if (form.password.length < 6) {
      setError('Password must be at least 6 characters.');
      return;
    }

    setLoading(true);
    try {
      const res = await fetch('/api/auth/register', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          email: form.email,
          password: form.password,
          name: form.name,
          department_name: form.department_name,
          department_type: form.department_type,
          fdid: form.fdid,
          state: form.state
        })
      });
      const data = await res.json();
      if (res.ok) {
        onRegister(data);
      } else {
        setError(data.error || 'Registration failed.');
      }
    } catch {
      setError('Network error. Please try again.');
    } finally {
      setLoading(false);
    }
  }

  return (
    <div className="auth-form">
      <h2>Register Your Agency</h2>
      <p className="auth-subtitle">Create an account to submit reviews and access premium features</p>
      {error && <div className="review-message error">{error}</div>}

      <form onSubmit={handleSubmit}>
        <div className="form-row">
          <div className="form-group">
            <label>Your Full Name *</label>
            <input type="text" value={form.name} onChange={e => update('name', e.target.value)} placeholder="e.g. Jane Smith" required />
          </div>
          <div className="form-group">
            <label>Email *</label>
            <input type="email" value={form.email} onChange={e => update('email', e.target.value)} placeholder="you@agency.gov" required />
          </div>
        </div>
        <div className="form-row">
          <div className="form-group">
            <label>Password *</label>
            <input type="password" value={form.password} onChange={e => update('password', e.target.value)} placeholder="Min 6 characters" required />
          </div>
          <div className="form-group">
            <label>Confirm Password *</label>
            <input type="password" value={form.confirmPassword} onChange={e => update('confirmPassword', e.target.value)} placeholder="Repeat password" required />
          </div>
        </div>
        <div className="form-row">
          <div className="form-group">
            <label>Department Name</label>
            <input type="text" value={form.department_name} onChange={e => update('department_name', e.target.value)} placeholder="e.g. Phoenix Fire Department" />
          </div>
          <div className="form-group">
            <label>Department Type</label>
            <select value={form.department_type} onChange={e => update('department_type', e.target.value)}>
              <option value="Fire">Fire</option>
              <option value="EMS">EMS</option>
              <option value="Police">Police</option>
              <option value="Combined">Combined</option>
            </select>
          </div>
        </div>
        <div className="form-row">
          <div className="form-group">
            <label>FDID (Fire Department ID)</label>
            <input type="text" value={form.fdid} onChange={e => update('fdid', e.target.value)} placeholder="e.g. CA-12345" />
            <span className="form-hint">Helps verify your department affiliation</span>
          </div>
          <div className="form-group">
            <label>State</label>
            <select value={form.state} onChange={e => update('state', e.target.value)}>
              <option value="">Select state</option>
              {['AL','AK','AZ','AR','CA','CO','CT','DE','FL','GA','HI','ID','IL','IN','IA','KS','KY','LA','ME','MD','MA','MI','MN','MS','MO','MT','NE','NV','NH','NJ','NM','NY','NC','ND','OH','OK','OR','PA','RI','SC','SD','TN','TX','UT','VT','VA','WA','WV','WI','WY'].map(s => (
                <option key={s} value={s}>{s}</option>
              ))}
            </select>
          </div>
        </div>

        <div className="verification-info">
          <h4>🔒 Verification Tiers</h4>
          <ul>
            <li><strong>Tier 1 (Auto):</strong> .gov or .mil email — instantly verified</li>
            <li><strong>Tier 2 (FDID):</strong> Provide your FDID for USFA registry matching</li>
            <li><strong>Tier 3 (Manual):</strong> Upload department ID for manual verification</li>
          </ul>
        </div>

        <button type="submit" className="btn btn-primary" style={{ width: '100%' }} disabled={loading}>
          {loading ? 'Creating account...' : 'Register Agency'}
        </button>
      </form>
      <p className="auth-switch">
        Already have an account?{' '}
        <button className="link-btn" onClick={onSwitchToLogin}>Sign in</button>
      </p>
    </div>
  );
}