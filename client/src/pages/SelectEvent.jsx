import { useState } from 'react';
import { FaCalendarAlt, FaClock, FaUsers, FaEnvelope, FaPhone, FaUser } from 'react-icons/fa';
import './SelectEvent.css';

const SelectEvent = () => {
    const [formData, setFormData] = useState({
        eventType: '',
        preferredDate: '',
        preferredTime: '',
        guestCount: '',
        fullName: '',
        email: '',
        phone: '',
        message: ''
    });

    const [submitted, setSubmitted] = useState(false);

    const eventTypes = [
        'Wedding',
        'Corporate Meeting',
        'Birthday Party',
        'Anniversary',
        'Social Gathering',
        'Conference',
        'Community Event',
        'Other'
    ];

    const handleChange = (e) => {
        setFormData({
            ...formData,
            [e.target.name]: e.target.value
        });
    };

    const handleSubmit = (e) => {
        e.preventDefault();
        // Here you would typically send the data to your backend
        console.log('Event Request:', formData);
        setSubmitted(true);

        // Reset form after 3 seconds
        setTimeout(() => {
            setSubmitted(false);
            setFormData({
                eventType: '',
                preferredDate: '',
                preferredTime: '',
                guestCount: '',
                fullName: '',
                email: '',
                phone: '',
                message: ''
            });
        }, 3000);
    };

    return (
        <div className="select-event-page">
            {/* Hero Section */}
            <section className="select-event-hero">
                <div className="select-event-hero-overlay"></div>
                <div className="select-event-hero-content">
                    <h1>Plan Your Event</h1>
                    <p>Let us help you create unforgettable memories</p>
                </div>
            </section>

            {/* Event Types Section */}
            <section className="event-types-section">
                <div className="container">
                    <h2 className="section-title">Events We Host</h2>
                    <div className="event-types-grid">
                        {eventTypes.slice(0, 7).map((type, index) => (
                            <div key={index} className="event-type-card">
                                <FaCalendarAlt className="event-type-icon" />
                                <h3>{type}</h3>
                            </div>
                        ))}
                    </div>
                </div>
            </section>

            {/* Booking Form Section */}
            <section className="booking-form-section">
                <div className="container">
                    <div className="form-wrapper">
                        <h2 className="section-title">Event Booking Request</h2>
                        <p className="form-subtitle">Fill out the form below and we'll get back to you within 24 hours</p>

                        {submitted && (
                            <div className="success-message">
                                <h3>Thank You!</h3>
                                <p>Your event request has been submitted successfully. We'll contact you soon!</p>
                            </div>
                        )}

                        <form onSubmit={handleSubmit} className="event-form">
                            <div className="form-row">
                                <div className="form-group">
                                    <label htmlFor="eventType">
                                        <FaCalendarAlt /> Event Type *
                                    </label>
                                    <select
                                        id="eventType"
                                        name="eventType"
                                        value={formData.eventType}
                                        onChange={handleChange}
                                        required
                                    >
                                        <option value="">Select Event Type</option>
                                        {eventTypes.map((type, index) => (
                                            <option key={index} value={type}>{type}</option>
                                        ))}
                                    </select>
                                </div>

                                <div className="form-group">
                                    <label htmlFor="guestCount">
                                        <FaUsers /> Estimated Guest Count *
                                    </label>
                                    <input
                                        type="number"
                                        id="guestCount"
                                        name="guestCount"
                                        value={formData.guestCount}
                                        onChange={handleChange}
                                        placeholder="Number of guests"
                                        required
                                        min="1"
                                    />
                                </div>
                            </div>

                            <div className="form-row">
                                <div className="form-group">
                                    <label htmlFor="preferredDate">
                                        <FaCalendarAlt /> Preferred Date *
                                    </label>
                                    <input
                                        type="date"
                                        id="preferredDate"
                                        name="preferredDate"
                                        value={formData.preferredDate}
                                        onChange={handleChange}
                                        required
                                    />
                                </div>

                                <div className="form-group">
                                    <label htmlFor="preferredTime">
                                        <FaClock /> Preferred Time *
                                    </label>
                                    <input
                                        type="time"
                                        id="preferredTime"
                                        name="preferredTime"
                                        value={formData.preferredTime}
                                        onChange={handleChange}
                                        required
                                    />
                                </div>
                            </div>

                            <div className="form-row">
                                <div className="form-group">
                                    <label htmlFor="fullName">
                                        <FaUser /> Full Name *
                                    </label>
                                    <input
                                        type="text"
                                        id="fullName"
                                        name="fullName"
                                        value={formData.fullName}
                                        onChange={handleChange}
                                        placeholder="Your full name"
                                        required
                                    />
                                </div>

                                <div className="form-group">
                                    <label htmlFor="phone">
                                        <FaPhone /> Phone Number *
                                    </label>
                                    <input
                                        type="tel"
                                        id="phone"
                                        name="phone"
                                        value={formData.phone}
                                        onChange={handleChange}
                                        placeholder="(123) 456-7890"
                                        required
                                    />
                                </div>
                            </div>

                            <div className="form-group">
                                <label htmlFor="email">
                                    <FaEnvelope /> Email Address *
                                </label>
                                <input
                                    type="email"
                                    id="email"
                                    name="email"
                                    value={formData.email}
                                    onChange={handleChange}
                                    placeholder="your.email@example.com"
                                    required
                                />
                            </div>

                            <div className="form-group">
                                <label htmlFor="message">
                                    Message / Special Requirements
                                </label>
                                <textarea
                                    id="message"
                                    name="message"
                                    value={formData.message}
                                    onChange={handleChange}
                                    placeholder="Tell us more about your event..."
                                    rows="5"
                                ></textarea>
                            </div>

                            <button type="submit" className="btn-submit-event">
                                Submit Event Request
                            </button>
                        </form>
                    </div>
                </div>
            </section>

            {/* Event Features Section */}
            <section className="event-features-section">
                <div className="container">
                    <h2 className="section-title">Event Features</h2>
                    <div className="features-grid">
                        <div className="feature-item">
                            <h3>Waterfront Event Halls</h3>
                            <p>Stunning views of Lake Erie and the Black River</p>
                        </div>
                        <div className="feature-item">
                            <h3>Custom Seating Arrangements</h3>
                            <p>Flexible layouts to suit your event needs</p>
                        </div>
                        <div className="feature-item">
                            <h3>Full-Service Catering</h3>
                            <p>Exceptional cuisine from our Grill & Games restaurant</p>
                        </div>
                        <div className="feature-item">
                            <h3>Dance Floor</h3>
                            <p>Spacious dance floor for celebrations</p>
                        </div>
                        <div className="feature-item">
                            <h3>Audio-Visual Equipment</h3>
                            <p>State-of-the-art AV technology</p>
                        </div>
                        <div className="feature-item">
                            <h3>Decoration & Lighting Setup</h3>
                            <p>Professional event styling and ambiance</p>
                        </div>
                    </div>
                </div>
            </section>
        </div>
    );
};

export default SelectEvent;
