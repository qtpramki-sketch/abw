import { useState } from 'react';
import { useParams, Link } from 'react-router-dom';
import { rooms } from '../data/rooms';
import BookingForm from '../components/BookingForm';
import './RoomDetails.css';

const RoomDetails = () => {
    const { id } = useParams();
    const [showBookingForm, setShowBookingForm] = useState(false);
    const room = rooms.find(r => r.id === parseInt(id));

    if (!room) {
        return (
            <div className="room-not-found">
                <h2>Room not found</h2>
                <Link to="/rooms" className="btn-back">Back to Rooms</Link>
            </div>
        );
    }

    return (
        <div className="room-details-page">
            <div className="room-details-header">
                <Link to="/rooms" className="back-link">&larr; Back to Rooms</Link>
                <h1>{room.name}</h1>
            </div>

            <div className="room-details-content">
                <div className="room-details-image">
                    <img src={room.image} alt={room.name} />
                </div>

                <div className="room-details-info">
                    <div className="price-tag">
                        <span className="amount">${room.price}</span>
                        <span className="per-night"> / Night</span>
                    </div>

                    <div className="room-meta">
                        <span>Capacity: {room.capacity} Guests</span>
                        <span>Size: 500 sq ft</span>
                    </div>

                    <p className="description">{room.details || room.description}</p>

                    <div className="amenities-section">
                        <h3>Amenities</h3>
                        <ul className="amenities-list">
                            {room.amenities && room.amenities.map((amenity, index) => (
                                <li key={index}>{amenity}</li>
                            ))}
                        </ul>
                    </div>

                    {!showBookingForm ? (
                        <button
                            className="btn-book-room"
                            onClick={() => setShowBookingForm(true)}
                        >
                            Book This Room
                        </button>
                    ) : (
                        <BookingForm room={room} onClose={() => setShowBookingForm(false)} />
                    )}
                </div>
            </div>
        </div>
    );
};

export default RoomDetails;
