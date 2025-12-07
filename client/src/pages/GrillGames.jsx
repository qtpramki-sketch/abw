import { FaUtensils, FaGlassMartini, FaGamepad, FaUsers, FaWater, FaExternalLinkAlt } from 'react-icons/fa';
import './GrillGames.css';

const GrillGames = () => {
    const restaurants = [
        {
            name: 'Broadway Grill & Games',
            image: '/images/restaurants/broadway_grill.jpg',
            description: 'A casual dining and entertainment experience with waterfront views',
            orderLink: 'https://order.toasttab.com/online/broadway-grill-games-301-broadway-ave',
            features: ['Indoor Dining', 'Bar & Lounge', 'Games & Entertainment', 'Family-Friendly']
        },
        {
            name: 'The Anchor Lorain',
            image: '/images/restaurants/anchor_lorain.jpg',
            description: 'Fine dining restaurant offering accessible gourmet cuisine',
            website: 'https://theanchorlorain.com/anchor/homePage.html',
            features: ['Fine Dining', 'Gourmet Cuisine', 'Elegant Atmosphere', 'Special Events']
        }
    ];

    return (
        <div className="grill-games-page">
            {/* Hero Section */}
            <section className="gg-hero">
                <div className="gg-hero-overlay"></div>
                <div className="gg-hero-content">
                    <h1>Our Restaurants</h1>
                    <p>Exceptional Dining Experiences</p>
                    <p className="gg-subtitle">From casual dining to fine cuisine, discover our restaurant offerings</p>
                </div>
            </section>

            {/* Restaurants Selection */}
            <section className="restaurants-selection">
                <div className="container">
                    <div className="restaurants-grid">
                        {restaurants.map((restaurant, index) => (
                            <div key={index} className="restaurant-card">
                                <div className="restaurant-image">
                                    <img src={restaurant.image} alt={restaurant.name} />
                                </div>
                                <div className="restaurant-content">
                                    <h2>{restaurant.name}</h2>
                                    <p className="restaurant-description">{restaurant.description}</p>
                                    <ul className="restaurant-features">
                                        {restaurant.features.map((feature, idx) => (
                                            <li key={idx}>{feature}</li>
                                        ))}
                                    </ul>
                                    <div className="restaurant-actions">
                                        {restaurant.orderLink && (
                                            <a
                                                href={restaurant.orderLink}
                                                target="_blank"
                                                rel="noopener noreferrer"
                                                className="btn btn-order"
                                            >
                                                Order Online <FaExternalLinkAlt />
                                            </a>
                                        )}
                                        {restaurant.website && (
                                            <a
                                                href={restaurant.website}
                                                target="_blank"
                                                rel="noopener noreferrer"
                                                className="btn btn-website"
                                            >
                                                Visit Website <FaExternalLinkAlt />
                                            </a>
                                        )}
                                    </div>
                                </div>
                            </div>
                        ))}
                    </div>
                </div>
            </section>

            {/* Gallery Section */}
            <section className="gg-gallery-section">
                <div className="container">
                    <h2 className="section-title">Broadway Grill & Games Pictures</h2>
                    <div className="gg-gallery-grid">
                        <div className="gg-gallery-item">
                            <img src="/images/grilandgames/image1.jpeg" alt="Grill and Games" />
                            <div className="gg-gallery-overlay">
                                <h3>Restaurant Interior</h3>
                            </div>
                        </div>
                        <div className="gg-gallery-item">
                            <img src="/images/grilandgames/image2.jpeg" alt="Grill and Games" />
                            <div className="gg-gallery-overlay">
                                <h3>Dining Area</h3>
                            </div>
                        </div>
                        <div className="gg-gallery-item">
                            <img src="/images/grilandgames/image3.jpeg" alt="Grill and Games" />
                            <div className="gg-gallery-overlay">
                                <h3>Bar & Lounge</h3>
                            </div>
                        </div>
                        <div className="gg-gallery-item">
                            <img src="/images/grilandgames/image4.jpeg" alt="Grill and Games" />
                            <div className="gg-gallery-overlay">
                                <h3>Entertainment Area</h3>
                            </div>
                        </div>
                        <div className="gg-gallery-item">
                            <img src="/images/grilandgames/image5.jpeg" alt="Grill and Games" />
                            <div className="gg-gallery-overlay">
                                <h3>Dining Experience</h3>
                            </div>
                        </div>
                    </div>
                </div>
            </section>

            {/* CTA Section */}
            <section className="gg-cta">
                <div className="container">
                    <h2>Visit Us Today</h2>
                    <p>Experience exceptional dining with stunning waterfront views</p>
                    <a href="/contact" className="btn btn-primary btn-large">Make a Reservation</a>
                </div>
            </section>
        </div>
    );
};

export default GrillGames;
