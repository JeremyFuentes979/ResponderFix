import { useState, useEffect } from 'react';

export default function ReviewForm({ technicianId, onReviewSubmitted }) {
  const [agencyName, setAgencyName] = useState('');
  const [rating, setRating] = useState(0);
  const [hover, setHover] = useState(0);
  const [reviewText, setReviewText] = useState('');
  const [workDescription, setWorkDescription] = useState('');
  const [submitting, setSubmitting] = useState(false);
  const [message, setMessage] = useState(null);

  async function handleSubmit(e) {
    e.preventDefault();
    if (!rating) {
      setMessage({ type: 'error', text: 'Please select a rating.' });
      return;
    }
    if (!agencyName.trim()) {
      setMessage({ type: 'error', text: 'Please enter your agency name.' });
      return;
    }
    if (!reviewText.trim()) {
      setMessage({ type: 'error', text: 'Please write a review.' });
      return;
    }

    setSubmitting(true);
    setMessage(null);

    try {
      const res = await fetch('/api/reviews', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          technician_id: technicianId,
          agency_name: agencyName.trim(),
          rating,
          review_text: reviewText.trim(),
          work_description: workDescription.trim()
        })
      });
      const data = await res.json();
      if (res.ok) {
        setMessage({ type: 'success', text: 'Review submitted successfully! Thank you for your feedback.' });
        setRating(0);
        setReviewText('');
        setWorkDescription('');
        if (onReviewSubmitted) onReviewSubmitted(data);
      } else {
        setMessage({ type: 'error', text: data.error || 'Failed to submit review.' });
      }
    } catch (err) {
      setMessage({ type: 'error', text: 'Network error. Please try again.' });
    } finally {
      setSubmitting(false);
    }
  }

  return (
    <div className="review-form">
      <h3>Submit a Review</h3>
      <p className="review-form-note">
        Share your experience with this technician/ shop. Reviews help other agencies make informed decisions.
      </p>

      {message && (
        <div className={`review-message ${message.type}`}>
          {message.text}
        </div>
      )}

      <form onSubmit={handleSubmit}>
        <div className="form-group">
          <label htmlFor="agencyName">Your Agency Name</label>
          <input
            id="agencyName"
            type="text"
            placeholder="e.g. Phoenix Fire Department"
            value={agencyName}
            onChange={e => setAgencyName(e.target.value)}
            required
          />
        </div>

        <div className="form-group">
          <label>Rating</label>
          <div className="star-rating">
            {[1, 2, 3, 4, 5].map(star => (
              <button
                key={star}
                type="button"
                className={`star-btn ${star <= (hover || rating) ? 'active' : ''}`}
                onClick={() => setRating(star)}
                onMouseEnter={() => setHover(star)}
                onMouseLeave={() => setHover(0)}
                aria-label={`${star} star${star > 1 ? 's' : ''}`}
              >
                ★
              </button>
            ))}
            <span className="rating-label">
              {rating > 0 ? `${rating}/5` : 'Select rating'}
            </span>
          </div>
        </div>

        <div className="form-group">
          <label htmlFor="workDescription">Work Description (optional)</label>
          <input
            id="workDescription"
            type="text"
            placeholder="e.g. Annual pump testing and brake inspection"
            value={workDescription}
            onChange={e => setWorkDescription(e.target.value)}
          />
        </div>

        <div className="form-group">
          <label htmlFor="reviewText">Review</label>
          <textarea
            id="reviewText"
            rows="4"
            placeholder="Describe your experience — quality of work, timeliness, communication..."
            value={reviewText}
            onChange={e => setReviewText(e.target.value)}
            required
          />
        </div>

        <button
          type="submit"
          className="btn btn-primary"
          disabled={submitting}
        >
          {submitting ? 'Submitting...' : 'Submit Review'}
        </button>
      </form>
    </div>
  );
}