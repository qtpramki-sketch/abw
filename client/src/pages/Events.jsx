import { Link } from 'react-router-dom';
import './Events.css';

const events = [
    {
        id: 1,
        title: 'NYE 2026',
        date: 'December 31, 2025 (Wednesday)',
        time: '6:30 PM - 12:30 AM',
        admission: '$70/person - Includes Dinner Buffet, 2 Alcoholic Beverages, Champagne Toast at Midnight (21+), Each (12 years and under)',
        description: 'MUSIC | FOOD | DANCE',
        location: 'ARIEL BROADWAY HOTEL PRESENTS',
        image: '/images/events/nye_2026.png',
        features: [
            'Cost: $70 / person includes dinner buffet',
            '2 alcoholic beverages',
            'Champagne toast at midnight',
            'Cash Bar',
            'Non-Alcoholic Drinks Included for Minors Under 21'
        ],
        registrationDeadline: 'Required by 12/25/25',
        cashBar: true,
        ageRestriction: 'Non-Alcoholic Drinks Included for Minors Under 21'
    },
    {
        id: 2,
        title: 'BRUNCH WITH SANTA',
        date: 'Saturday, December 20, 2025',
        time: 'Brunch time slot: 9:00 AM - 11:00 AM or 12:00 PM - 2:00 PM',
        admission: '$15/adult, $10/child (12 & under)',
        description: 'Come Join Santa for Brunch!',
        location: 'The Anchor Restaurant at Historic Ariel Broadway Hotel, 301 Broadway, Lorain',
        image: '/images/events/brunch_santa.png',
        features: [
            'Brunch Buffet',
            'Coffee & Juice',
            'Free Pictures with Santa'
        ],
        specialNote: 'Serving 9 am - 11 am & 12 pm - 2 pm'
    }
];

const Events = () => {
    return (
        <div className="events-page">
            <div className="events-hero">
                <h1>Events & Celebrations</h1>
                <p>Make your event extraordinary at Ariel Broadway Hotel</p>
            </div>

            <div className="events-intro">
                <h2>Your Perfect Event Venue</h2>
                <p>
                    Whether you're planning an intimate gathering or a grand celebration, our versatile event spaces
                    and experienced team are here to bring your vision to life. From weddings to corporate events,
                    we provide exceptional service and attention to detail.
                </p>
            </div>

            <div className="events-grid">
                {events.map(event => (
                    <div key={event.id} className="event-card">
                        <div className="event-image">
                            <img src={event.image} alt={event.title} />
                        </div>
                        <div className="event-content">
                            <h3>{event.title}</h3>
                            {event.date && (
                                <p className="event-date"><strong>Date & Time:</strong> {event.date}</p>
                            )}
                            {event.time && (
                                <p className="event-time">{event.time}</p>
                            )}
                            <p className="event-description">{event.description}</p>
                            {event.admission && (
                                <div className="event-admission">
                                    <strong>Admission:</strong>
                                    <p>{event.admission}</p>
                                </div>
                            )}
                            {event.location && (
                                <p className="event-location"><strong>Location:</strong> {event.location}</p>
                            )}
                            <div className="event-features">
                                <strong>Features:</strong>
                                <ul>
                                    {event.features.map((feature, index) => (
                                        <li key={index}>{feature}</li>
                                    ))}
                                </ul>
                            </div>
                            {event.registrationDeadline && (
                                <p className="event-deadline"><strong>Registration:</strong> {event.registrationDeadline}</p>
                            )}
                            {event.specialNote && (
                                <p className="event-note">{event.specialNote}</p>
                            )}
                            <Link to={`/event-registration?eventId=${event.id}`} className="btn-inquire">Book Now</Link>
                        </div>
                    </div>
                ))}
            </div>

            <div className="events-cta">
                <h2>Ready to Plan Your Event?</h2>
                <p>Contact our event planning team to discuss your needs and get a custom quote.</p>
                <Link to="/contact" className="btn-contact">Contact Event Team</Link>
            </div>
        </div>
    );
};

export default Events;
