import { useState, useEffect } from 'react';
import ReviewForm from './ReviewForm';

export default function TechnicianDetail({ techId, onBack }) {
  const [tech, setTech] = useState(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  useEffect(() => {
    loadDetail();
  }, [techId]);

  async function loadDetail() {
    setLoading(true);
    setError(null);
    try {
      const res = await fetch(`/api/technicians/${techId}`);
      if (!res.ok) throw new Error('Not found');
      const data = await res.json();
      setTech(data);
    } catch (err) {
      setError('Could not load technician details.');
    } finally {
      setLoading(false);
    }
  }

  if (loading) return <div className="loading">Loading details...</div>;
  if (error) return <div className="error">{error} <button className="btn btn-outline" onClick={onBack}>Go Back</button></div>;
  if (!tech) return null;

  return (
    <div className="tech-detail">
      <button className="btn btn-outline back-btn" onClick={onBack}>← Back to Directory</button>

      <div className="detail-header">
        <div>
          <h1>{tech.name}</h1>
          <div className="detail-location">
            📍 {tech.location_city}, {tech.location_state}
            {tech.shop_name && ` • ${tech.shop_name}`}
          </div>
          <div className="badges detail-badges">
            {tech.is_mobile ? (
              <span className="badge badge-mobile">Mobile Service</span>
            ) : (
              <span className="badge badge-shop">Shop Based</span>
            )}
            {tech.verified ? (
              <span className="badge badge-verified">✓ Verified</span>
            ) : null}
          </div>
        </div>
      </div>

      {tech.bio && (
        <div className="detail-section">
          <h2>About</h2>
          <p className="detail-bio">{tech.bio}</p>
        </div>
      )}

      <div className="detail-columns">
        <div className="detail-section">
          <h2>Specialties</h2>
          {tech.specialties?.length > 0 ? (
            <ul className="specialty-list">
              {tech.specialties.map((s, i) => (
                <li key={i}>
                  <span className="specialty-icon">🔧</span>
                  {s.specialty_name}
                  {s.years_experience > 0 && (
                    <span className="years-badge">{s.years_experience}+ yrs</span>
                  )}
                </li>
              ))}
            </ul>
          ) : (
            <p className="empty-text">No specialties listed.</p>
          )}
        </div>

        <div className="detail-section">
          <h2>Certifications</h2>
          {tech.certifications?.length > 0 ? (
            <ul className="cert-list">
              {tech.certifications.map((c, i) => (
                <li key={i} className="cert-item">
                  <div className="cert-header">
                    <span className="cert-icon">📜</span>
                    <span className="cert-name">{c.certification_name}</span>
                    {c.verified ? (
                      <span className="badge badge-verified-sm">✓</span>
                    ) : null}
                  </div>
                  {c.issuing_body && (
                    <div className="cert-issuer">{c.issuing_body}</div>
                  )}
                  {c.certification_number && (
                    <div className="cert-number">#{c.certification_number}</div>
                  )}
                  {c.expiry_date && (
                    <div className="cert-expiry">Expires: {c.expiry_date}</div>
                  )}
                </li>
              ))}
            </ul>
          ) : (
            <p className="empty-text">No certifications listed.</p>
          )}
        </div>
      </div>

      <div className="detail-section">
        <h2>Reviews ({tech.reviews?.length || 0})</h2>
        {tech.reviews?.length > 0 ? (
          <div className="reviews-list">
            {tech.reviews.map((r, i) => (
              <div key={i} className="review-card">
                <div className="review-header">
                  <span className="review-agency">{r.agency_name}</span>
                  <span className="review-rating">
                    {'★'.repeat(r.rating)}{'☆'.repeat(5 - r.rating)}
                    <span className="review-rating-num">{r.rating}/5</span>
                  </span>
                </div>
                {r.work_description && (
                  <div className="review-work">Work: {r.work_description}</div>
                )}
                <p className="review-text">{r.review_text}</p>
                <div className="review-date">{r.created_at}</div>
              </div>
            ))}
          </div>
        ) : (
          <p className="empty-text">No reviews yet. Be the first to review this technician!</p>
        )}
      </div>

      <div className="detail-section">
        <ReviewForm 
          technicianId={tech.id} 
          onReviewSubmitted={() => loadDetail()} 
        />
      </div>
    </div>
  );
}