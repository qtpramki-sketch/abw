import { useState, useEffect } from 'react';
import { useSearchParams } from 'react-router-dom';
import './EventRegistration.css';

const EventRegistration = () => {
    const [searchParams] = useSearchParams();
    const eventId = searchParams.get('eventId');

    // Scroll to top when component mounts
    useEffect(() => {
        window.scrollTo(0, 0);
    }, []);

    // Mock event data - in production, this would come from an API
    const eventData = {
        1: {
            title: 'NYE 2026',
            date: 'December 31, 2025 (Wednesday)',
            time: '6:30 PM - 12:30 AM',
            location: 'Ariel Broadway Hotel',
            price: 70
        },
        2: {
            title: 'BRUNCH WITH SANTA',
            date: 'Saturday, December 20, 2025',
            time: '9:00 AM - 11:00 AM or 12:00 PM - 2:00 PM',
            location: 'The Anchor Restaurant at Historic Ariel Broadway Hotel',
            price: 15
        }
    };

    const event = eventData[eventId] || eventData[1];

    const [formData, setFormData] = useState({
        firstName: '',
        lastName: '',
        title: '',
        organization: '',
        email: '',
        phone1: '',
        phone2: '',
        phone3: '',
        memberType: '',
        paymentType: '',
        numberOfAttendees: 1,
        attendees: [{ firstName: '', lastName: '', email: '', phone: '', organization: '' }]
    });

    const [totalCost, setTotalCost] = useState(event.price);

    const handleChange = (e) => {
        const { name, value } = e.target;
        setFormData(prev => ({
            ...prev,
            [name]: value
        }));
    };

    const handleAttendeeCountChange = (e) => {
        const count = parseInt(e.target.value);
        setFormData(prev => ({
            ...prev,
            numberOfAttendees: count
        }));
        setTotalCost(count * event.price);

        // Update attendees array
        const newAttendees = Array(count).fill(null).map((_, i) =>
            formData.attendees[i] || { firstName: '', lastName: '', email: '', phone: '', organization: '' }
        );
        setFormData(prev => ({
            ...prev,
            attendees: newAttendees
        }));
    };

    const handleAttendeeChange = (index, field, value) => {
        const newAttendees = [...formData.attendees];
        newAttendees[index] = {
            ...newAttendees[index],
            [field]: value
        };
        setFormData(prev => ({
            ...prev,
            attendees: newAttendees
        }));
    };

    const handleSubmit = (e) => {
        e.preventDefault();

        // Validate form
        if (!formData.firstName || !formData.lastName || !formData.email ||
            !formData.phone1 || !formData.phone2 || !formData.phone3) {
            alert('Please fill in all required fields');
            return;
        }

        if (!formData.paymentType) {
            alert('Please select a payment type');
            return;
        }

        // In production, this would submit to backend
        console.log('Form submitted:', formData);

        if (formData.paymentType === 'creditCard') {
            // Redirect to PayPal or payment gateway
            alert('Redirecting to payment gateway...');
            // window.location.href = 'payment-gateway-url';
        } else {
            // Show payment by check instructions
            alert(`Registration submitted! Total: $${totalCost}\n\nPlease call (216)-577-2420 to make a payment by credit card or send a check to:\n\nAriel Broadway Hotel\nATTN: ${event.title}\n301 Broadway\nLorain, OH 44052`);
        }
    };

    return (
        <div className="event-registration-page">
            <div className="registration-header">
                <h1>{event.title}</h1>
                <p className="event-details">
                    {event.date} | TIME: {event.time}
                </p>
                <p className="event-location">LOCATION: {event.location}</p>
            </div>

            <div className="registration-container">
                <form onSubmit={handleSubmit} className="registration-form">
                    <div className="form-section-header">
                        <h2>Registration Information</h2>
                        <span className="required-note"><span className="required">*</span> - Mandatory</span>
                    </div>

                    {/* Personal Information */}
                    <div className="form-section">
                        <div className="form-row">
                            <div className="form-group">
                                <label>First Name <span className="required">*</span></label>
                                <input
                                    type="text"
                                    name="firstName"
                                    value={formData.firstName}
                                    onChange={handleChange}
                                    maxLength="50"
                                    required
                                />
                            </div>
                            <div className="form-group">
                                <label>Last Name <span className="required">*</span></label>
                                <input
                                    type="text"
                                    name="lastName"
                                    value={formData.lastName}
                                    onChange={handleChange}
                                    maxLength="50"
                                    required
                                />
                            </div>
                        </div>

                        <div className="form-row">
                            <div className="form-group">
                                <label>Title</label>
                                <input
                                    type="text"
                                    name="title"
                                    value={formData.title}
                                    onChange={handleChange}
                                    maxLength="50"
                                />
                            </div>
                            <div className="form-group">
                                <label>Organization <span className="required">*</span></label>
                                <input
                                    type="text"
                                    name="organization"
                                    value={formData.organization}
                                    onChange={handleChange}
                                    maxLength="50"
                                    required
                                />
                            </div>
                        </div>

                        <div className="form-row">
                            <div className="form-group">
                                <label>Email <span className="required">*</span></label>
                                <input
                                    type="email"
                                    name="email"
                                    value={formData.email}
                                    onChange={handleChange}
                                    maxLength="50"
                                    required
                                />
                            </div>
                            <div className="form-group">
                                <label>Phone <span className="required">*</span></label>
                                <div className="phone-inputs">
                                    <input
                                        type="text"
                                        name="phone1"
                                        value={formData.phone1}
                                        onChange={handleChange}
                                        maxLength="3"
                                        placeholder="123"
                                        required
                                    />
                                    <span>-</span>
                                    <input
                                        type="text"
                                        name="phone2"
                                        value={formData.phone2}
                                        onChange={handleChange}
                                        maxLength="3"
                                        placeholder="456"
                                        required
                                    />
                                    <span>-</span>
                                    <input
                                        type="text"
                                        name="phone3"
                                        value={formData.phone3}
                                        onChange={handleChange}
                                        maxLength="4"
                                        placeholder="7890"
                                        required
                                    />
                                </div>
                            </div>
                        </div>
                    </div>

                    {/* Payment Type */}
                    <div className="form-section">
                        <div className="form-group">
                            <label>Select Payment Type <span className="required">*</span></label>
                            <div className="radio-group">
                                <label className="radio-label">
                                    <input
                                        type="radio"
                                        name="paymentType"
                                        value="creditCard"
                                        onChange={handleChange}
                                        required
                                    />
                                    Payment by Credit Card
                                </label>
                                <label className="radio-label">
                                    <input
                                        type="radio"
                                        name="paymentType"
                                        value="check"
                                        onChange={handleChange}
                                        required
                                    />
                                    Payment by Check / Phone
                                </label>
                            </div>
                        </div>
                    </div>

                    {/* Attendee Details */}
                    <div className="form-section attendee-section">
                        <h3>Attendee(s) Details</h3>
                        <div className="attendee-count">
                            <label><strong>Number of person(s)</strong> <span className="required">*</span></label>
                            <select
                                value={formData.numberOfAttendees}
                                onChange={handleAttendeeCountChange}
                                required
                            >
                                {Array.from({ length: 25 }, (_, i) => i + 1).map(num => (
                                    <option key={num} value={num}>{num}</option>
                                ))}
                            </select>
                            <span className="total-cost">
                                <strong>Total Cost: ${totalCost}</strong>
                            </span>
                        </div>

                        <div className="attendee-table-wrapper">
                            <table className="attendee-table">
                                <thead>
                                    <tr>
                                        <th>S.No</th>
                                        <th>First Name <span className="required">*</span></th>
                                        <th>Last Name <span className="required">*</span></th>
                                        <th>Email</th>
                                        <th>Phone</th>
                                        <th>Organization</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    {formData.attendees.map((attendee, index) => (
                                        <tr key={index}>
                                            <td>{index + 1}</td>
                                            <td>
                                                <input
                                                    type="text"
                                                    value={attendee.firstName}
                                                    onChange={(e) => handleAttendeeChange(index, 'firstName', e.target.value)}
                                                    required
                                                />
                                            </td>
                                            <td>
                                                <input
                                                    type="text"
                                                    value={attendee.lastName}
                                                    onChange={(e) => handleAttendeeChange(index, 'lastName', e.target.value)}
                                                    required
                                                />
                                            </td>
                                            <td>
                                                <input
                                                    type="email"
                                                    value={attendee.email}
                                                    onChange={(e) => handleAttendeeChange(index, 'email', e.target.value)}
                                                />
                                            </td>
                                            <td>
                                                <input
                                                    type="tel"
                                                    value={attendee.phone}
                                                    onChange={(e) => handleAttendeeChange(index, 'phone', e.target.value)}
                                                />
                                            </td>
                                            <td>
                                                <input
                                                    type="text"
                                                    value={attendee.organization}
                                                    onChange={(e) => handleAttendeeChange(index, 'organization', e.target.value)}
                                                />
                                            </td>
                                        </tr>
                                    ))}
                                </tbody>
                            </table>
                        </div>
                    </div>

                    <div className="form-actions">
                        <button type="submit" className="btn-register">
                            Register
                        </button>
                    </div>
                </form>
            </div>
        </div>
    );
};

export default EventRegistration;
