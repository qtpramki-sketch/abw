import { useState, useEffect } from 'react';
import {
    FaWifi,
    FaSnowflake,
    FaTv,
    FaCoffee,
    FaParking,
    FaConciergeBell,
    FaSuitcase
} from 'react-icons/fa';

import { GiElevator } from 'react-icons/gi';

import './Hotel.css';

const Hotel = () => {
    const [rooms, setRooms] = useState([]);
    const [loading, setLoading] = useState(true);
    const [error, setError] = useState(null);

    useEffect(() => {
        fetchRooms();
    }, []);

    const fetchRooms = async () => {
        try {
            setLoading(true);
            const response = await fetch('http://localhost:5000/api/rooms');
            if (!response.ok) {
                throw new Error('Failed to fetch rooms');
            }
            const data = await response.json();
            setRooms(data);
            setError(null);
        } catch (err) {
            console.error('Error fetching rooms:', err);
            setError(err.message);
            // Fallback to mock data if API fails
            setRooms([
                {
                    _id: '1',
                    name: 'River View King Room Non-Smoking',
                    type: 'Room',
                    description: 'The Riverview King room has a King bed, microwave and mini refrigerator. Experience beautiful views of the Black River, Black River Landing and the Bascule Bridge.',
                    images: ['/images/rooms/room_king_river_view.jpg'],
                    amenities: [
                        'King Bed',
                        'Microwave',
                        'Mini Refrigerator',
                        'River View',
                        'Non-Smoking',
                        'Free Wi-Fi'
                    ]
                },
                {
                    _id: '2',
                    name: 'Lake View Double Queen Room Non-Smoking',
                    type: 'Room',
                    description: 'The large Lakeview Double Queen room has two Queen Beds, microwave and mini refrigerator. Experience beautiful views of Lake Erie, the Lorain Lighthouse and spectacular sunsets from the Lakeview QQ rooms.',
                    images: ['/images/rooms/room_double_queen.jpg'],
                    amenities: [
                        '2 Queen Beds',
                        'Microwave',
                        'Mini Refrigerator',
                        'Lake View',
                        'Non-Smoking',
                        'Free Wi-Fi'
                    ]
                },
                {
                    _id: '3',
                    name: 'Lakeview King Suite Non-Smoking',
                    type: 'Suite',
                    description: 'The Lakeview King Suite is equipped with a King bed in a private bedroom, and queen sofa bed and kitchenette in the sitting room. Experience beautiful views of Lake Erie, the Lorain Lighthouse, and spectacular sunsets from the Lakeview King Suites.',
                    images: ['/images/rooms/room_king_lake_view.jpg', '/images/rooms/room_suite_living_area.jpg'],
                    amenities: [
                        'King Bed',
                        'Queen Sofa Bed',
                        'Kitchenette',
                        'Private Bedroom',
                        'Lake View',
                        'Non-Smoking',
                        'Free Wi-Fi'
                    ]
                }
            ]);
        } finally {
            setLoading(false);
        }
    };

    const services = [
        { icon: <FaConciergeBell />, name: 'Front Desk', description: '24/7 service' },
        { icon: <FaConciergeBell />, name: 'Concierge', description: 'Personal assistance' },
        { icon: <FaParking />, name: 'Free Parking', description: 'Complimentary parking' },
        { icon: <FaWifi />, name: 'High-Speed Wi-Fi', description: 'Throughout the hotel' },
        { icon: <FaCoffee />, name: 'Housekeeping', description: 'Daily service' },
        { icon: <GiElevator />, name: 'Elevator Access', description: 'All floors' },
        { icon: <FaSuitcase />, name: 'Luggage Storage', description: 'Secure storage' }
    ];

    return (
        <div className="hotel-page">
            {/* Hero Section */}
            <section className="hotel-hero">
                <div className="hotel-hero-overlay"></div>
                <div className="hotel-hero-content">
                    <h1>Hotel Rooms & Accommodation</h1>
                    <p style={{ color: 'white' }}>Experience luxury and comfort with breathtaking waterfront views</p>
                </div>
            </section>

            {/* Rooms Section */}
            <section className="rooms-section">
                <div className="container">
                    <h2 className="section-title">Rooms & Suites</h2>

                    {loading && (
                        <div className="loading-message">
                            <p>Loading rooms...</p>
                        </div>
                    )}

                    {error && (
                        <div className="error-message">
                            <p>Note: Displaying sample rooms. {error}</p>
                        </div>
                    )}

                    <div className="rooms-grid">
                        {rooms.map(room => (
                            <div key={room._id || room.id} className="room-card">
                                <div className="room-image-wrapper">
                                    <img
                                        src={room.images?.[0] || room.image || 'https://images.unsplash.com/photo-1611892440504-42a792e24d32?w=800'}
                                        alt={room.name}
                                        className="room-image"
                                    />
                                    <div className="room-badge">{room.type}</div>
                                </div>
                                <div className="room-content">
                                    <h3 className="room-name">{room.name}</h3>
                                    {room.description && (
                                        <p className="room-description">{room.description}</p>
                                    )}
                                    <ul className="room-features">
                                        {(room.amenities || room.features || []).map((feature, index) => (
                                            <li key={index}>
                                                <span className="feature-bullet">✓</span>
                                                {feature}
                                            </li>
                                        ))}
                                    </ul>
                                    {room.price && (
                                        <p className="room-price">${room.price}/night</p>
                                    )}
                                    <a href="https://direct-book.com/properties/arielbroadwayhoteldirect" target="_blank" rel="noopener noreferrer" className="btn-book-room">Book Now</a>
                                </div>
                            </div>
                        ))}
                    </div>
                </div>
            </section>

            {/* Amenities on Premises Section */}
            <section className="amenities-premises-section">
                <div className="container">
                    <h2 className="section-title">Amenities on the Premises</h2>
                    <div className="amenities-grid">
                        <div className="amenity-card">
                            <h3>The Gilmore</h3>
                            <p>A fine dining restaurant, open for Breakfast, Lunch and Dinner from 8am to midnight.</p>
                            <a href="https://www.thegilmorerestaurant.com/" target="_blank" rel="noopener noreferrer" className="btn-link">Visit Website</a>
                        </div>
                        <div className="amenity-card">
                            <h3>Broadway Boutique</h3>
                            <p>Chocolate and Candy Shop, Boutique Gift Shop, located on the 1st floor.</p>
                        </div>
                        <div className="amenity-card">
                            <h3>Cakes by the Lake</h3>
                            <p>Bakery with cakes, cupcakes, pastries, cookies and other gourmet bakery on the 1st floor.</p>
                        </div>
                        <div className="amenity-card">
                            <h3>Lolipops</h3>
                            <p>Gift shop with unique Lorain centric gift items on the 1st floor.</p>
                        </div>
                        <div className="amenity-card">
                            <h3>Wellness</h3>
                            <p>Swimming pool and Exercise room, located on the ground floor.</p>
                        </div>
                    </div>
                </div>
            </section>

            {/* Services Section */}
            <section className="services-section">
                <div className="container">
                    <h2 className="section-title">Hotel Services</h2>
                    <div className="services-grid">
                        {services.map((service, index) => (
                            <div key={index} className="service-card">
                                <div className="service-icon">{service.icon}</div>
                                <h3>{service.name}</h3>
                                <p>{service.description}</p>
                            </div>
                        ))}
                    </div>
                </div>
            </section>

            {/* CTA Section */}
            <section className="hotel-cta">
                <div className="container">
                    <h2>Ready to Book Your Stay?</h2>
                    <p>Contact us today to reserve your room</p>
                    <div className="contact-info-block">
                        <p><strong>For Room Reservations & Front Desk:</strong> 440-246-6669</p>
                        <p><strong>Manager (Laurie Cadwallader):</strong> 216-202-0593</p>
                    </div>
                    <a href="https://direct-book.com/properties/arielbroadwayhoteldirect" target="_blank" rel="noopener noreferrer" className="btn btn-primary btn-large">Book Now</a>
                    <br />
                    <br />
                    <a href="/contact" className="btn btn-outline">Contact Us</a>
                </div>
            </section>
        </div>
    );
};

export default Hotel;
