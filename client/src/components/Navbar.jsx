import { useState } from 'react';
import { Link } from 'react-router-dom';
import { FaBars, FaTimes } from 'react-icons/fa';
import './Navbar.css';

const Navbar = () => {
    const [isOpen, setIsOpen] = useState(false);

    const toggleMenu = () => setIsOpen(!isOpen);

    return (
        <nav className="navbar">
            <div className="navbar-container">
                <Link to="/" className="navbar-logo">
                    <img src="/logo.png" alt="Ariel Broadway Hotel" className="navbar-logo-img" />
                </Link>
                <div className="menu-icon" onClick={toggleMenu}>
                    {isOpen ? <FaTimes /> : <FaBars />}
                </div>
                <ul className={isOpen ? 'nav-menu active' : 'nav-menu'}>
                    <li className="nav-item">
                        <Link to="/" className="nav-links" onClick={toggleMenu}>Home</Link>
                    </li>
                    <li className="nav-item">
                        <Link to="/hotel" className="nav-links" onClick={toggleMenu}>Hotel</Link>
                    </li>
                    <li className="nav-item">
                        <Link to="/events" className="nav-links" onClick={toggleMenu}>Events</Link>
                    </li>
                    <li className="nav-item">
                        <Link to="/grill-games" className="nav-links" onClick={toggleMenu}>Restaurants</Link>
                    </li>
                    <li className="nav-item">
                        <Link to="/amenities" className="nav-links" onClick={toggleMenu}>Amenities</Link>
                    </li>
                    <li className="nav-item">
                        <Link to="/gallery" className="nav-links" onClick={toggleMenu}>Gallery</Link>
                    </li>
                    <li className="nav-item">
                        <Link to="/media" className="nav-links" onClick={toggleMenu}>Media</Link>
                    </li>
                    <li className="nav-item">
                        <Link to="/contact" className="nav-links" onClick={toggleMenu}>Contact Us</Link>
                    </li>
                </ul>
                <Link to="/select-event" className="btn-select-event">Select Event</Link>
            </div>
        </nav>
    );
};

export default Navbar;
