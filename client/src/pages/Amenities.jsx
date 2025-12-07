import {
    FaSwimmingPool,
    FaDumbbell,
    FaUtensils,
    FaShoppingBag,
    FaShip,
    FaTicketAlt,
    FaBicycle,
    FaWater,
    FaTree,
    FaLandmark,
    FaMusic,
    FaBowlingBall
} from 'react-icons/fa';
import './Amenities.css';

const Amenities = () => {
    const premisesAmenities = [
        {
            icon: <FaUtensils />,
            title: 'Broadway Grill & Games',
            description: 'Restaurant, bar & arcade offering great food and fun games. Open Mon-Thu 4PM-9PM, Fri-Sat Noon-11PM, Sun Noon-9PM. Lower Level.'
        },
        {
            icon: <FaUtensils />,
            title: 'The Gilmore',
            description: 'A fine dining restaurant, open for Breakfast, Lunch and Dinner from 8am to midnight on the 1st floor.'
        },
        {
            icon: <FaUtensils />,
            title: 'The Anchor - Lorain',
            description: 'Opening April 2, 2025. Delicious food with breathtaking views of Lake Erie and the Lorain Lighthouse on the first floor.'
        },
        {
            icon: <FaShoppingBag />,
            title: 'Broadway Boutique',
            description: 'A chocolate and candy shop featuring a boutique-style gift shop, located on the 1st floor.'
        },
        {
            icon: <FaShoppingBag />,
            title: 'Lolipops',
            description: 'A gift shop offering unique Lorain-centric gift items, located on the 1st floor.'
        },
        {
            icon: <FaShoppingBag />,
            title: 'Lorain Clothing',
            description: 'Retail clothing store expected to open in April 2025 on the 1st floor.'
        },
        {
            icon: <FaSwimmingPool />,
            title: 'Pool & Exercise Room',
            description: 'Indoor swimming pool and fully equipped exercise room located on the ground floor.'
        }
    ];

    const toursAndRecreation = [
        {
            icon: <FaShip />,
            title: 'Tour Packages',
            description: 'Lorain Lighthouse, Lake Erie Sunset Cruises, River Nature Tours, and other Boat Tours from Black River Landing docks.'
        },
        {
            icon: <FaTicketAlt />,
            title: 'Jet Express Trips',
            description: 'Scheduled trips to Put-In-Bay Islands, Browns Games, and private events from Black River Landing docks.'
        },
        {
            icon: <FaUtensils />,
            title: 'Dinner Packages',
            description: 'Including shows at the Lorain Palace Theater and Rockin\' on the River Concert Series (when available).'
        },
        {
            icon: <FaBicycle />,
            title: 'Recreation Activities',
            description: 'Biking downtown & Mile Long Pier, Swimming at Lakeview Beach Park, Kayak/Paddleboard Rentals, Bird Watching, and Fishing.'
        }
    ];

    const attractions = [
        {
            title: 'Lakeview Park',
            description: 'Known for the Historical Rose Garden, beautiful beach on Lake Erie, stunning sunsets, lighthouse views, and recreational activities.',
            icon: <FaTree />
        },
        {
            title: 'Lorain Lighthouse',
            description: 'Voted best lighthouse on Lake Erie. A short boat ride away featuring sunset dinners and historic tours.',
            icon: <FaLandmark />
        },
        {
            title: 'Rockin\' on the River',
            description: 'Northeast Ohio\'s longest running outdoor concert series showcasing national and local talent across various genres.',
            icon: <FaMusic />
        },
        {
            title: 'Oasis Marinas',
            description: 'Protected harbor with access to fishing, sailing, and boating, just half a mile from the hotel.',
            icon: <FaWater />
        },
        {
            title: 'LoCo \'Yaks',
            description: 'Eco-friendly and educational open-water kayak instruction for all ages, supporting waterway preservation.',
            icon: <FaWater />
        },
        {
            title: 'Mile Long Pier',
            description: 'Features a marina, fishing, and lakefront restaurant. Perfect for leisurely strolls and breathtaking sunsets.',
            icon: <FaWater />
        },
        {
            title: 'Palace Theatre',
            description: 'Historic 1928 theatre hosting plays, concerts, and productions, recently renovated with exquisite architecture.',
            icon: <FaLandmark />
        },
        {
            title: 'The Summer Market',
            description: 'Annual riverfront market with 120+ vendors selling vintage finds, art, and decor, benefiting local charities.',
            icon: <FaShoppingBag />
        },
        {
            title: 'Rebman Recreation',
            description: '24-lane family-owned bowling alley with Cafe 53 for snacks and appetizers.',
            icon: <FaBowlingBall />
        },
        {
            title: 'Bicycling (Metro Parks)',
            description: 'Miles of scenic bike paths along the Black River extending through Elyria, Oberlin, and Kipton.',
            icon: <FaBicycle />
        }
    ];

    return (
        <div className="amenities-page">
            {/* Hero Section */}
            <section className="amenities-hero">
                <div className="amenities-hero-overlay"></div>
                <div className="amenities-hero-content">
                    <h1>Amenity & Recreation</h1>
                    <p>Discover everything Ariel Broadway Hotel and Lorain have to offer</p>
                </div>
            </section>

            {/* On Premises Section */}
            <section className="amenities-grid-section">
                <div className="container">
                    <h2 className="section-title">Amenities on the Premises</h2>
                    <p className="section-subtitle">Convenience and entertainment right at your doorstep</p>
                    <div className="amenities-grid">
                        {premisesAmenities.map((item, index) => (
                            <div key={index} className="amenity-card">
                                <div className="amenity-icon-wrapper">
                                    <div className="amenity-icon">{item.icon}</div>
                                </div>
                                <h3>{item.title}</h3>
                                <p>{item.description}</p>
                            </div>
                        ))}
                    </div>
                </div>
            </section>

            {/* Tours & Recreation Section */}
            <section className="amenities-highlights">
                <div className="container">
                    <h2 className="section-title" style={{ color: '#fff' }}>Tours & Recreation</h2>
                    <div className="amenities-grid">
                        {toursAndRecreation.map((item, index) => (
                            <div key={index} className="amenity-card" style={{ background: 'rgba(255,255,255,0.1)', borderColor: 'rgba(255,255,255,0.2)', color: '#fff' }}>
                                <div className="amenity-icon-wrapper">
                                    <div className="amenity-icon" style={{ color: '#d4af6a' }}>{item.icon}</div>
                                </div>
                                <h3 style={{ color: '#fff' }}>{item.title}</h3>
                                <p style={{ color: '#ddd' }}>{item.description}</p>
                            </div>
                        ))}
                    </div>
                </div>
            </section>

            {/* Local Attractions Section */}
            <section className="amenities-grid-section" style={{ background: '#f8f9fa' }}>
                <div className="container">
                    <h2 className="section-title">Things to do Around the Hotel</h2>
                    <p className="section-subtitle">Explore the vibrant culture and nature of Lorain</p>
                    <div className="amenities-grid">
                        {attractions.map((item, index) => (
                            <div key={index} className="amenity-card">
                                <div className="amenity-icon-wrapper">
                                    <div className="amenity-icon">{item.icon}</div>
                                </div>
                                <h3>{item.title}</h3>
                                <p>{item.description}</p>
                            </div>
                        ))}
                    </div>
                </div>
            </section>

            {/* CTA Section */}
            <section className="amenities-cta">
                <div className="container">
                    <h2>Ready to Book Your Stay?</h2>
                    <p>Experience the best of Ariel Broadway Hotel and Lorain</p>
                    <a href="/hotel" className="btn btn-primary btn-large">Book Now</a>
                </div>
            </section>
        </div>
    );
};

export default Amenities;
