import { Link } from 'react-router-dom';
import { FaWater, FaBed, FaCalendarAlt, FaUtensils, FaDumbbell, FaGift } from 'react-icons/fa';
import './Home.css';

const Home = () => {
    return (
        <div className="home-page">
            {/* Hero Section */}
            <section className="hero-section">
                <div className="hero-overlay"></div>
                <div className="hero-content">
                    <h1 className="hero-title">Ariel Broadway Hotel</h1>
                    <p className="hero-subtitle">Historic Boutique Hotel & Event Center</p>
                    <p className="hero-features">Waterfront Views | Luxury Rooms | Premium Events</p>
                    <div className="hero-buttons">
                        <Link to="/hotel" className="btn btn-primary">Book Now</Link>
                        <Link to="/events" className="btn btn-secondary">View Events</Link>
                        <Link to="/contact" className="btn btn-outline">Contact Us</Link>
                    </div>
                </div>
            </section>

            {/* About Section */}
            <section className="about-section">
                <div className="container">
                    <h2 className="section-title">About the Hotel</h2>
                    <div className="about-content">
                        <p className="about-text">
                            Ariel Broadway Hotel is a historic boutique-style hotel originally built in 1925.
                            Located in Lorain, Ohio, the hotel offers breathtaking views of Lake Erie, the Black River,
                            and the iconic Lorain Lighthouse. It is a perfect destination for leisure travelers,
                            business guests, and event hosting.
                        </p>
                        <p className="about-text">
                            Guests can enjoy close proximity to popular attractions such as Lakeview Park, Palace Theater,
                            Black River Landing, and Vermilion River Reservation.
                        </p>
                    </div>
                </div>
            </section>

            {/* Key Highlights Section */}
            <section className="highlights-section">
                <div className="container">
                    <h2 className="section-title">Key Highlights</h2>
                    <div className="highlights-grid">
                        <div className="highlight-card">
                            <div className="highlight-icon">
                                <FaWater />
                            </div>
                            <h3>Luxury Waterfront Rooms</h3>
                            <p>Stunning views of Lake Erie and Black River from every room</p>
                        </div>
                        <div className="highlight-card">
                            <div className="highlight-icon">
                                <FaCalendarAlt />
                            </div>
                            <h3>Event & Wedding Hosting</h3>
                            <p>Premium event spaces for your special occasions</p>
                        </div>
                        <div className="highlight-card">
                            <div className="highlight-icon">
                                <FaUtensils />
                            </div>
                            <h3>Fine Dining Restaurant</h3>
                            <p>Grill & Games offers exceptional dining experiences</p>
                        </div>
                        <div className="highlight-card">
                            <div className="highlight-icon">
                                <FaDumbbell />
                            </div>
                            <h3>Indoor Swimming Pool</h3>
                            <p>State-of-the-art pool and fitness center</p>
                        </div>
                        <div className="highlight-card">
                            <div className="highlight-icon">
                                <FaDumbbell />
                            </div>
                            <h3>Fitness Center</h3>
                            <p>Fully equipped gym for your wellness needs</p>
                        </div>
                        <div className="highlight-card">
                            <div className="highlight-icon">
                                <FaGift />
                            </div>
                            <h3>Gift Shop and Bakery</h3>
                            <p>Boutique shopping and fresh baked goods</p>
                        </div>
                    </div>
                </div>
            </section>

            {/* Upcoming Events Section */}
            <section className="upcoming-events-section">
                <div className="container">
                    <h2 className="section-title">Upcoming Special Events</h2>
                    <div className="events-preview-grid">
                        <div className="event-preview-card">
                            <h3>Brunch with Santa</h3>
                            <p className="event-date">Saturday, December 20, 2025</p>
                            <p>Join us for a magical brunch with Santa! Includes brunch buffet, coffee, juice, and pictures with Santa.</p>
                            <Link to="/events" className="btn-text">Learn More →</Link>
                        </div>
                        <div className="event-preview-card">
                            <h3>New Year Event 2026</h3>
                            <p className="event-date">Dec 31, 2025 (Wednesday)</p>
                            <p>Celebrate in style with dinner, drinks, and stunning rooftop views of the lake and fireworks.</p>
                            <Link to="/events" className="btn-text">Learn More →</Link>
                        </div>
                    </div>
                </div>
            </section>

            {/* Our Properties Section */}
            <section className="properties-section">
                <div className="container">
                    <h2 className="section-title">Our Properties</h2>
                    <p className="section-subtitle">Discover our family of venues and businesses</p>
                    <div className="properties-grid">
                        <a href="https://theanchorlorain.com/anchor/homePage.html" target="_blank" rel="noopener noreferrer" className="property-card">
                            <div className="property-image">
                                <img src="/images/restaurants/anchor_lorain.jpg" alt="The Anchor Lorain" />
                            </div>
                            <div className="property-content">
                                <h3>The Anchor Lorain</h3>
                                <p>Fine dining restaurant offering accessible gourmet cuisine</p>
                            </div>
                        </a>
                        <a href="/grill-games" className="property-card">
                            <div className="property-image">
                                <img src="/images/restaurants/broadway_grill.jpg" alt="Broadway Grill & Games" />
                            </div>
                            <div className="property-content">
                                <h3>Broadway Grill & Games</h3>
                                <p>Casual dining and entertainment with waterfront views</p>
                            </div>
                        </a>
                        <a href="https://ariellasalle.com" target="_blank" rel="noopener noreferrer" className="property-card">
                            <div className="property-image">
                                <img src="/images/properties/lasalle_theatre.jpg" alt="Ariel Lasalle Theatre" />
                            </div>
                            <div className="property-content">
                                <h3>Ariel Lasalle Theatre</h3>
                                <p>Historic theatre for performances and special events</p>
                            </div>
                        </a>
                        <a href="http://www.arielinternationalcenter.com" target="_blank" rel="noopener noreferrer" className="property-card">
                            <div className="property-image">
                                <img src="/images/properties/international_center.jpg" alt="Ariel International Center" />
                            </div>
                            <div className="property-content">
                                <h3>Ariel International Center</h3>
                                <p>International business and cultural event center</p>
                            </div>
                        </a>
                        <a href="http://www.arielpearlcenter.com" target="_blank" rel="noopener noreferrer" className="property-card">
                            <div className="property-image">
                                <img src="/images/properties/pearl_center.jpg" alt="Ariel Pearl Center" />
                            </div>
                            <div className="property-content">
                                <h3>Ariel Pearl Center</h3>
                                <p>Historic event center in Old Brooklyn</p>
                            </div>
                        </a>
                        <a href="https://www.arielventures.com" target="_blank" rel="noopener noreferrer" className="property-card">
                            <div className="property-image">
                                <img src="/images/properties/ariel_ventures.jpg" alt="Ariel Ventures, LLC" />
                            </div>
                            <div className="property-content">
                                <h3>Ariel Ventures, LLC</h3>
                                <p>Economic development and business advisory services</p>
                            </div>
                        </a>
                    </div>
                </div>
            </section>

            {/* CTA Section */}
            <section className="cta-section">
                <div className="container">
                    <h2>Experience Historic Luxury</h2>
                    <p>Book your stay at Ariel Broadway Hotel today</p>
                    <Link to="/hotel" className="btn btn-large">Explore Our Rooms</Link>
                </div>
            </section>
        </div>
    );
};

export default Home;
