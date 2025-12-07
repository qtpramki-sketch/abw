import React from 'react';
import './Footer.css';

const Footer = () => {
    return (
        <footer className="footer">
            <div className="footer-container">
                <div className="footer-section">
                    <h3>Ariel Broadway Hotel</h3>
                    <p>301 Broadway, Lorain, OH 44052</p>
                    <p>Phone: (440) 246-6669</p>
                    <p>Email: info@arielbroadwayhotel.com</p>
                </div>
                <div className="footer-section">
                    <h4>Quick Links</h4>
                    <ul>
                        <li><a href="/">Home</a></li>
                        <li><a href="/rooms">Rooms</a></li>
                        <li><a href="/events">Events</a></li>
                        <li><a href="/contact">Contact</a></li>
                    </ul>
                </div>
                <div className="footer-section">
                    <h4>Follow Us</h4>
                    <div className="social-icons">
                        {/* Add social icons here later */}
                        <span>Facebook</span>
                        <span>Instagram</span>
                    </div>
                </div>
            </div>
            <div className="footer-bottom">
                <p>&copy; {new Date().getFullYear()} Ariel Broadway Hotel. All rights reserved.</p>
            </div>
        </footer>
    );
};

export default Footer;
