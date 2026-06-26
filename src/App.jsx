import { useState, useEffect } from 'react'
import './App.css'
import TechnicianDetail from './components/TechnicianDetail'
import LoginForm from './components/LoginForm'
import RegisterForm from './components/RegisterForm'

function App() {
  const [view, setView] = useState('list') // 'list' | 'detail' | 'login' | 'register'
  const [selectedTechId, setSelectedTechId] = useState(null)
  const [user, setUser] = useState(null)
  const [searchTerm, setSearchTerm] = useState('')
  const [specialtyFilter, setSpecialtyFilter] = useState('')
  const [technicians, setTechnicians] = useState([])
  const [specialties, setSpecialties] = useState([])
  const [stats, setStats] = useState({ techs: 0, agencies: 0, reviews: 0 })
  const [loading, setLoading] = useState(true)

  // Check for existing session on mount
  useEffect(() => {
    const savedToken = localStorage.getItem('responderfix_token')
    if (savedToken) {
      fetch('/api/auth/me', { headers: { 'Authorization': `Bearer ${savedToken}` } })
        .then(r => r.json())
        .then(data => {
          if (data.id) setUser(data)
          else localStorage.removeItem('responderfix_token')
        })
        .catch(() => localStorage.removeItem('responderfix_token'))
    }
    loadStats()
    loadSpecialties()
  }, [])

  useEffect(() => {
    if (view === 'list') loadTechnicians()
  }, [searchTerm, specialtyFilter, view])

  async function loadStats() {
    try {
      const data = await fetch('/api/stats').then(r => r.json())
      setStats(data)
    } catch { console.warn('API not available yet') }
  }

  async function loadSpecialties() {
    try {
      const data = await fetch('/api/specialties').then(r => r.json())
      setSpecialties(data)
    } catch { console.warn('Could not load specialties') }
  }

  async function loadTechnicians() {
    setLoading(true)
    try {
      const params = new URLSearchParams()
      if (searchTerm) params.set('search', searchTerm)
      if (specialtyFilter) params.set('specialty', specialtyFilter)
      const qs = params.toString()
      const url = qs ? `/api/technicians?${qs}` : '/api/technicians'
      const data = await fetch(url).then(r => r.json())
      setTechnicians(data)
    } catch (err) {
      console.warn('Could not load technicians:', err)
    } finally {
      setLoading(false)
    }
  }

  function openDetail(techId) {
    setSelectedTechId(techId)
    setView('detail')
  }

  function backToList() {
    setSelectedTechId(null)
    setView('list')
  }

  function handleLogin(data) {
    localStorage.setItem('responderfix_token', data.token)
    setUser(data)
    setView('list')
    loadStats()
  }

  function handleLogout() {
    const token = localStorage.getItem('responderfix_token')
    if (token) {
      fetch('/api/auth/logout', {
        method: 'POST',
        headers: { 'Authorization': `Bearer ${token}` }
      }).catch(() => {})
    }
    localStorage.removeItem('responderfix_token')
    setUser(null)
  }

  // Auth views
  if (view === 'login') {
    return (
      <div className="app">
        <header>
          <a href="/" className="logo" onClick={(e) => { e.preventDefault(); setView('list'); }}>Responder<span>Fix</span></a>
        </header>
        <div className="auth-page">
          <LoginForm
            onLogin={handleLogin}
            onSwitchToRegister={() => setView('register')}
          />
        </div>
        <footer><p>&copy; 2026 ResponderFix</p></footer>
      </div>
    )
  }

  if (view === 'register') {
    return (
      <div className="app">
        <header>
          <a href="/" className="logo" onClick={(e) => { e.preventDefault(); setView('list'); }}>Responder<span>Fix</span></a>
        </header>
        <div className="auth-page">
          <RegisterForm
            onRegister={handleLogin}
            onSwitchToLogin={() => setView('login')}
          />
        </div>
        <footer><p>&copy; 2026 ResponderFix</p></footer>
      </div>
    )
  }

  // Detail view
  if (view === 'detail' && selectedTechId) {
    return (
      <div className="app">
        <header>
          <a href="/" className="logo" onClick={(e) => { e.preventDefault(); backToList(); }}>Responder<span>Fix</span></a>
          <nav>
            <button className="btn btn-outline" onClick={backToList}>← Directory</button>
            {user && <span className="user-badge">{user.name}</span>}
          </nav>
        </header>
        <TechnicianDetail techId={selectedTechId} onBack={backToList} />
        <footer><p>&copy; 2026 ResponderFix — Bridging public safety agencies with certified EVTs.</p></footer>
      </div>
    )
  }

  // List view (main)
  return (
    <div className="app">
      <header>
        <a href="/" className="logo">Responder<span>Fix</span></a>
        <nav>
          <a href="#technicians">Find Technicians</a>
          <a href="#agencies">For Agencies</a>
          {user ? (
            <>
              <span className="user-badge">
                {user.verification_tier === 1 ? '✓ ' : ''}{user.name}
                {user.verification_tier > 0 && (
                  <span className={`v-tier v-tier-${user.verification_tier}`}>T{user.verification_tier}</span>
                )}
              </span>
              <button className="btn btn-outline" onClick={handleLogout}>Sign Out</button>
            </>
          ) : (
            <>
              <button className="btn btn-outline" onClick={() => setView('login')}>Sign In</button>
              <button className="btn btn-primary" onClick={() => setView('register')}>Register</button>
            </>
          )}
        </nav>
      </header>

      <section className="hero">
        <h1>Find Certified <span>Emergency Vehicle</span> Technicians</h1>
        <p>
          The dedicated platform connecting public safety agencies with qualified 
          Emergency Vehicle Technicians (EVTs). Verified certifications, transparent reviews.
        </p>
        <div className="hero-buttons">
          <button className="btn btn-primary btn-lg" onClick={() => document.getElementById('technicians').scrollIntoView({ behavior: 'smooth' })}>Find a Technician</button>
          <button className="btn btn-outline btn-lg">For Agencies</button>
        </div>
      </section>

      <section className="stats">
        <div className="stat-card">
          <h3>{stats.techs}</h3>
          <p>Verified EVTs</p>
        </div>
        <div className="stat-card">
          <h3>{stats.agencies}</h3>
          <p>Registered Agencies</p>
        </div>
        <div className="stat-card">
          <h3>{stats.reviews}</h3>
          <p>Verified Reviews</p>
        </div>
        <div className="stat-card">
          <h3>{stats.users || 0}</h3>
          <p>Agency Accounts</p>
        </div>
      </section>

      <section id="technicians">
        <h2 className="section-title">Featured Technicians</h2>
        <div className="search-bar">
          <input 
            type="text" 
            placeholder="Search by name, city, or shop..."
            value={searchTerm}
            onChange={e => setSearchTerm(e.target.value)}
          />
          <select
            value={specialtyFilter}
            onChange={e => setSpecialtyFilter(e.target.value)}
          >
            <option value="">All Specialties</option>
            {specialties.map(s => (
              <option key={s} value={s}>{s}</option>
            ))}
          </select>
        </div>

        {loading ? (
          <div className="loading">Loading technicians...</div>
        ) : (
          <div className="tech-grid">
            {technicians.length === 0 ? (
              <div className="no-results">No technicians found. Try adjusting your search.</div>
            ) : (
              technicians.map(tech => (
                <div key={tech.id} className="tech-card clickable" onClick={() => openDetail(tech.id)}>
                  <h3>{tech.name}</h3>
                  <div className="location">
                    📍 {tech.location_city}, {tech.location_state}
                    {tech.shop_name && ` • ${tech.shop_name}`}
                  </div>
                  <div className="badges">
                    {tech.is_mobile ? (
                      <span className="badge badge-mobile">Mobile Service</span>
                    ) : (
                      <span className="badge badge-shop">Shop Based</span>
                    )}
                    {tech.specialties?.slice(0, 4).map(s => (
                      <span key={s} className="badge badge-specialty">{s}</span>
                    ))}
                    {tech.specialties?.length > 4 && (
                      <span className="badge badge-specialty">+{tech.specialties.length - 4} more</span>
                    )}
                  </div>
                  <div className="tech-meta">
                    <span className="rating">⭐ {tech.rating || 'N/A'} ({tech.review_count || 0} reviews)</span>
                    <span className="certs">{tech.certifications_count || 0} certification(s)</span>
                  </div>
                </div>
              ))
            )}
          </div>
        )}
      </section>

      <section id="features">
        <h2 className="section-title">Why ResponderFix?</h2>
        <div className="features">
          <div className="feature-card">
            <div className="feature-icon">🔧</div>
            <h3>Certified EVTs Only</h3>
            <p>Every technician on our platform has verified certifications. No guesswork — know their qualifications upfront.</p>
          </div>
          <div className="feature-card">
            <div className="feature-icon">⭐</div>
            <h3>Verified Reviews</h3>
            <p>Real reviews from verified public safety agencies. Make informed decisions based on peer experience.</p>
          </div>
          <div className="feature-card">
            <div className="feature-icon">📱</div>
            <h3>Mobile &amp; Shop Options</h3>
            <p>Filter by mobile technicians who come to you or specialized shops with full-service capabilities.</p>
          </div>
        </div>
      </section>

      <footer>
        <p>&copy; 2026 ResponderFix — Bridging public safety agencies with certified EVTs.</p>
      </footer>
    </div>
  )
}

export default App