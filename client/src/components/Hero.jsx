import './Hero.css';

const Hero = () => {
    return (
        <div className="hero-container">
            <div className="hero-badge">
                <span className="badge-dot"></span> Historic Luxury on Broadway
            </div>

            <h1 className="hero-title">
                Experience Timeless <br />
                <span className="hero-highlight">Elegance & Comfort</span>
            </h1>

            <p className="hero-description">
                Discover the perfect blend of historic charm and modern luxury at Ariel Broadway Hotel.
                Lorain's premier destination for weddings, events, and unforgettable stays.
            </p>

            <div className="hero-btns">
                <button className="btn btn-primary">
                    Book Your Stay <span className="arrow-icon">→</span>
                </button>
                <button className="btn btn-outline">Explore Events</button>
            </div>

            <div className="hero-features-bar">
                <div className="feature-pill">
                    <span className="feature-icon">🏨</span> Luxury Rooms
                </div>
                <div className="feature-pill">
                    <span className="feature-icon">🥂</span> Weddings & Events
                </div>
                <div className="feature-pill">
                    <span className="feature-icon">🍖</span> Grill & Games
                </div>
            </div>
        </div>
    );
};

export default Hero;
