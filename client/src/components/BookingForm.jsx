import { useState } from 'react';
import './BookingForm.css';

const BookingForm = ({ room, onClose }) => {
    const [formData, setFormData] = useState({
        checkIn: '',
        checkOut: '',
        guests: 1,
        name: '',
        email: '',
        phone: ''
    });

    const handleChange = (e) => {
        const { name, value } = e.target;
        setFormData(prev => ({ ...prev, [name]: value }));
    };

    const handleSubmit = async (e) => {
        e.preventDefault();

        // Calculate total price (mock calculation)
        const start = new Date(formData.checkIn);
        const end = new Date(formData.checkOut);
        const nights = Math.ceil((end - start) / (1000 * 60 * 60 * 24));
        const totalPrice = nights * room.price;

        const bookingData = {
            guestName: formData.name,
            guestEmail: formData.email,
            guestPhone: formData.phone,
            room: "65e5d5d5d5d5d5d5d5d5d5d5", // Placeholder ID until we have real IDs from DB
            checkInDate: formData.checkIn,
            checkOutDate: formData.checkOut,
            totalPrice: totalPrice > 0 ? totalPrice : room.price,
            guests: formData.guests
        };

        try {
            const response = await fetch('http://localhost:5000/api/bookings', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                },
                body: JSON.stringify(bookingData),
            });

            if (response.ok) {
                const result = await response.json();
                console.log('Booking Success:', result);
                alert('Booking request sent successfully!');
                if (onClose) onClose();
            } else {
                const error = await response.json();
                alert('Error: ' + error.message);
            }
        } catch (error) {
            console.error('Booking Error:', error);
            alert('Failed to send booking request.');
        }
    };

    return (
        <div className="booking-form-container">
            <h3>Book {room.name}</h3>
            <form onSubmit={handleSubmit} className="booking-form">
                <div className="form-group">
                    <label>Check-In Date</label>
                    <input
                        type="date"
                        name="checkIn"
                        required
                        onChange={handleChange}
                    />
                </div>
                <div className="form-group">
                    <label>Check-Out Date</label>
                    <input
                        type="date"
                        name="checkOut"
                        required
                        onChange={handleChange}
                    />
                </div>
                <div className="form-group">
                    <label>Guests</label>
                    <input
                        type="number"
                        name="guests"
                        min="1"
                        max={room.capacity}
                        value={formData.guests}
                        onChange={handleChange}
                        required
                    />
                </div>
                <div className="form-group">
                    <label>Full Name</label>
                    <input
                        type="text"
                        name="name"
                        placeholder="John Doe"
                        required
                        onChange={handleChange}
                    />
                </div>
                <div className="form-group">
                    <label>Email</label>
                    <input
                        type="email"
                        name="email"
                        placeholder="john@example.com"
                        required
                        onChange={handleChange}
                    />
                </div>
                <div className="form-group">
                    <label>Phone</label>
                    <input
                        type="tel"
                        name="phone"
                        placeholder="(555) 123-4567"
                        required
                        onChange={handleChange}
                    />
                </div>
                <button type="submit" className="btn-submit-booking">Confirm Booking</button>
            </form>
        </div>
    );
};

export default BookingForm;
