import { useState } from 'react';
import { Link } from 'react-router-dom';
import './Contact.css';

const Contact = () => {
    const [formData, setFormData] = useState({
        name: '',
        email: '',
        phone: '',
        subject: '',
        message: ''
    });
    const [loading, setLoading] = useState(false);
    const [submitStatus, setSubmitStatus] = useState({ type: '', message: '' });

    const handleChange = (e) => {
        const { name, value } = e.target;
        setFormData(prev => ({ ...prev, [name]: value }));
        // Clear status message when user starts typing
        if (submitStatus.message) {
            setSubmitStatus({ type: '', message: '' });
        }
    };

    const handleSubmit = async (e) => {
        e.preventDefault();
        setLoading(true);
        setSubmitStatus({ type: '', message: '' });

        try {
            const response = await fetch('http://localhost:5000/api/contacts', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                },
                body: JSON.stringify(formData),
            });

            const data = await response.json();

            if (response.ok) {
                setSubmitStatus({
                    type: 'success',
                    message: data.message || 'Thank you for contacting us! We will get back to you soon.'
                });
                setFormData({ name: '', email: '', phone: '', subject: '', message: '' });
            } else {
                setSubmitStatus({
                    type: 'error',
                    message: data.message || 'Failed to submit the form. Please try again.'
                });
            }
        } catch (error) {
            console.error('Contact form error:', error);
            setSubmitStatus({
                type: 'error',
                message: 'Network error. Please check your connection and try again.'
            });
        } finally {
            setLoading(false);
        }
    };

    return (
        <div className="contact-page">
            <div className="contact-header">
                <h1>Contact Us</h1>
                <p>We'd love to hear from you. Get in touch with us today!</p>
            </div>

            {/* Team Introduction */}
            <section className="team-intro">
                <div className="container">
                    <p>The partners of Ariel Broadway Hotel are of the highest caliber, whose credentials include MBA, CPA, Attorney, MA-Tax, and Engineer, bring exceptional skills and over 80 years of combined business management, sales and service experience in economic development finance and tax, real estate development, turn around management, international business, and Information Technology.</p>
                </div>
            </section>

            {/* Team Members Section */}
            <section className="team-section">
                <div className="container">
                    <h2 className="section-title">Our Team</h2>
                    <div className="team-grid">
                        {/* Radhika Reddy */}
                        <div className="team-member">
                            <div className="team-member-image">
                                <img src="/images/team/radhika.jpg" alt="Radhika Reddy" />
                            </div>
                            <div className="team-member-info">
                                <h3>Radhika Reddy, MBA, MA-Tax</h3>
                                <p className="team-role">Partner, Ariel Broadway Hotel</p>
                                <div className="team-contact">
                                    <p>Direct Phone: 216-344-9441</p>
                                    <p>Direct Fax: 216-373-7356</p>
                                    <p>Cell: 216-577-2420</p>
                                    <p>Email: rr@arielbroadwayhotel.com</p>
                                </div>
                                <Link to="/team/radhika" className="team-link">Click here for more information about Radhika Reddy</Link>
                            </div>
                        </div>

                        {/* Laurie Cadwallader */}
                        <div className="team-member">
                            <div className="team-member-image">
                                <img src="/images/team/placeholder.jpg" alt="Laurie Cadwallader" />
                            </div>
                            <div className="team-member-info">
                                <h3>Laurie Cadwallader</h3>
                                <p className="team-role">Manager, Ariel Broadway Hotel</p>
                                <div className="team-contact">
                                    <p>Direct Ph: 216-785-4902</p>
                                    <p>Fax: (216) 373-7356</p>
                                    <p>Email: lc@arielbroadwayhotel.com</p>
                                </div>
                            </div>
                        </div>

                        {/* Sheilla Riggs */}
                        <div className="team-member">
                            <div className="team-member-image">
                                <img src="/images/team/placeholder.jpg" alt="Sheilla Riggs" />
                            </div>
                            <div className="team-member-info">
                                <h3>Sheilla Riggs</h3>
                                <p className="team-role">Event Manager, Ariel Broadway Hotel</p>
                                <div className="team-contact">
                                    <p>Direct Ph: 216-548-9605</p>
                                    <p>Fax: (216) 373-7356</p>
                                    <p>Email: events@arielbroadwayhotel.com</p>
                                </div>
                            </div>
                        </div>

                        {/* Irene Zawadiwsky */}
                        <div className="team-member">
                            <div className="team-member-image">
                                <img src="/images/team/irene.jpg" alt="Irene Zawadiwsky" />
                            </div>
                            <div className="team-member-info">
                                <h3>Irene Zawadiwsky, MBA, BChE</h3>
                                <p className="team-role">Partner, Ariel Broadway Hotel</p>
                                <div className="team-contact">
                                    <p>Direct Phone: 216-344-9447</p>
                                    <p>Direct Fax: 216-373-7358</p>
                                    <p>Cell: 216-533-9341</p>
                                    <p>Email: iz@arielbroadwayhotel.com</p>
                                </div>
                                <Link to="/team/irene" className="team-link">Click here for more information about Irene Zawadiwsky</Link>
                            </div>
                        </div>

                        {/* Lynn Selzer */}
                        <div className="team-member">
                            <div className="team-member-image">
                                <img src="/images/team/lynn.jpg" alt="Lynn Selzer" />
                            </div>
                            <div className="team-member-info">
                                <h3>Lynn Selzer, CPA, Attorney, MBA</h3>
                                <p className="team-role">Partner, Ariel Broadway Hotel</p>
                                <div className="team-contact">
                                    <p>Direct Phone: 216-344-9442</p>
                                    <p>Direct Fax: 216-373-7357</p>
                                    <p>Cell: 216-559-3411</p>
                                    <p>Email: ls@arielbroadwayhotel.com</p>
                                </div>
                                <Link to="/team/lynn" className="team-link">Click here for more information about Lynn Selzer</Link>
                            </div>
                        </div>
                    </div>
                </div>
            </section>

            <div className="contact-content">
                <div className="contact-info">
                    <div className="info-card">
                        <h3>Address</h3>
                        <p>301 Broadway</p>
                        <p>Lorain, OH 44052</p>
                    </div>

                    <div className="info-card">
                        <h3>Phone</h3>
                        <p>Front Desk: (440) 246-6669</p>
                        <p>Manager: (216) 202-0593</p>
                        <p>Events: 216-548-9605</p>
                    </div>

                    <div className="info-card">
                        <h3>Email</h3>
                        <p>info@arielbroadwayhotel.com</p>
                    </div>

                    <div className="info-card">
                        <h3>Hours</h3>
                        <p>Front Desk: 24/7</p>
                        <p>Office: Mon-Fri 9AM-5PM</p>
                    </div>
                </div>

                <div className="contact-form-section">
                    <h2>Send us a Message</h2>
                    <form onSubmit={handleSubmit} className="contact-form">
                        <div className="form-row">
                            <div className="form-group">
                                <label>Name *</label>
                                <input
                                    type="text"
                                    name="name"
                                    value={formData.name}
                                    onChange={handleChange}
                                    required
                                />
                            </div>
                            <div className="form-group">
                                <label>Email *</label>
                                <input
                                    type="email"
                                    name="email"
                                    value={formData.email}
                                    onChange={handleChange}
                                    required
                                />
                            </div>
                        </div>

                        <div className="form-row">
                            <div className="form-group">
                                <label>Phone</label>
                                <input
                                    type="tel"
                                    name="phone"
                                    value={formData.phone}
                                    onChange={handleChange}
                                />
                            </div>
                            <div className="form-group">
                                <label>Subject *</label>
                                <input
                                    type="text"
                                    name="subject"
                                    value={formData.subject}
                                    onChange={handleChange}
                                    required
                                />
                            </div>
                        </div>

                        <div className="form-group">
                            <label>Message *</label>
                            <textarea
                                name="message"
                                rows="6"
                                value={formData.message}
                                onChange={handleChange}
                                required
                            ></textarea>
                        </div>

                        {submitStatus.message && (
                            <div className={`status-message ${submitStatus.type}`}>
                                {submitStatus.message}
                            </div>
                        )}

                        <button
                            type="submit"
                            className="btn-submit"
                            disabled={loading}
                        >
                            {loading ? 'Sending...' : 'Send Message'}
                        </button>
                    </form>
                </div>
            </div>
        </div>
    );
};

export default Contact;
