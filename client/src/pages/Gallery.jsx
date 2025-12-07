import { useState } from 'react';
import './Gallery.css';

const Gallery = () => {
    const [activeCategory, setActiveCategory] = useState('all');

    const categories = [
        { id: 'all', name: 'All Photos' },
        { id: 'exterior', name: 'Hotel Exterior' },
        { id: 'rooms', name: 'Guest Rooms' },
        { id: 'events', name: 'Event Halls' },
        { id: 'dining', name: 'Restaurant & Dining' },
        { id: 'fitness', name: 'Pool & Fitness Center' },
        { id: 'waterfront', name: 'Waterfront Views' },
        { id: 'night', name: 'Night Views' }
    ];

    const images = [
        { id: 1, category: 'rooms', url: '/images/gallery/Lakeview King Suite1.jpg', title: 'Lakeview King Suite' },
        { id: 2, category: 'rooms', url: '/images/gallery/Lakeview King Suite2.jpg', title: 'Lakeview King Suite' },
        { id: 3, category: 'exterior', url: '/images/gallery/ariel_on_broadway003.jpg', title: 'Hotel Exterior' },
        { id: 4, category: 'exterior', url: '/images/gallery/ariel_on_broadway009.jpg', title: 'Hotel Exterior' },
        { id: 5, category: 'exterior', url: '/images/gallery/ariel_on_broadway110.jpg', title: 'Hotel Exterior' },
        { id: 6, category: 'exterior', url: '/images/gallery/ariel_on_broadway126.jpg', title: 'Hotel Exterior' },
        { id: 7, category: 'exterior', url: '/images/gallery/ariel_on_broadway133.jpg', title: 'Hotel Exterior' },
        { id: 8, category: 'events', url: '/images/gallery/image1.jpg', title: 'Event Space' },
        { id: 9, category: 'events', url: '/images/gallery/image2.jpg', title: 'Event Space' },
        { id: 10, category: 'events', url: '/images/gallery/image3.jpg', title: 'Event Space' },
        { id: 11, category: 'events', url: '/images/gallery/image4.jpg', title: 'Event Space' },
        { id: 12, category: 'dining', url: '/images/gallery/img_0013.jpg', title: 'Dining' },
        { id: 13, category: 'dining', url: '/images/gallery/img_0047.jpg', title: 'Dining' },
        { id: 14, category: 'dining', url: '/images/gallery/img_0062.jpg', title: 'Dining' },
        { id: 15, category: 'fitness', url: '/images/gallery/img_0168.jpg', title: 'Fitness & Pool' },
        { id: 16, category: 'fitness', url: '/images/gallery/img_0206.jpg', title: 'Fitness & Pool' },
        { id: 17, category: 'fitness', url: '/images/gallery/img_0224.jpg', title: 'Fitness & Pool' },
        { id: 18, category: 'waterfront', url: '/images/gallery/img_0639.jpg', title: 'Waterfront' },
        { id: 19, category: 'waterfront', url: '/images/gallery/img_0643.jpg', title: 'Waterfront' },
        { id: 20, category: 'waterfront', url: '/images/gallery/img_0649.jpg', title: 'Waterfront' },
        { id: 21, category: 'night', url: '/images/gallery/img_0650.jpg', title: 'Night View' },
        { id: 22, category: 'night', url: '/images/gallery/img_0651.jpg', title: 'Night View' },
        { id: 23, category: 'events', url: '/images/gallery/img_0906.jpg', title: 'Event Detail' },
        { id: 24, category: 'events', url: '/images/gallery/img_0908.jpg', title: 'Event Detail' },
        { id: 25, category: 'events', url: '/images/gallery/img_0909.jpg', title: 'Event Detail' },
        { id: 26, category: 'rooms', url: '/images/gallery/img_0911.jpg', title: 'Room Detail' },
        { id: 27, category: 'rooms', url: '/images/gallery/img_0912.jpg', title: 'Room Detail' },
        { id: 28, category: 'rooms', url: '/images/gallery/img_0913.jpg', title: 'Room Detail' },
        { id: 29, category: 'rooms', url: '/images/gallery/img_0914.jpg', title: 'Room Detail' },
        { id: 30, category: 'exterior', url: '/images/gallery/img_0915.jpg', title: 'Hotel View' },
        { id: 31, category: 'exterior', url: '/images/gallery/img_0916.jpg', title: 'Hotel View' },
        { id: 32, category: 'exterior', url: '/images/gallery/img_0917.jpg', title: 'Hotel View' },
        { id: 33, category: 'dining', url: '/images/gallery/img_0919.jpg', title: 'Dining Area' },
        { id: 34, category: 'dining', url: '/images/gallery/img_1884.jpg', title: 'Dining Area' },
        { id: 35, category: 'dining', url: '/images/gallery/img_2797.jpg', title: 'Dining Area' },
        { id: 36, category: 'fitness', url: '/images/gallery/img_2805.jpg', title: 'Gym' },
        { id: 37, category: 'waterfront', url: '/images/gallery/img_2913.jpg', title: 'View' },
        { id: 38, category: 'waterfront', url: '/images/gallery/img_3368.jpg', title: 'View' },
        { id: 39, category: 'night', url: '/images/gallery/img_3760.jpg', title: 'Evening' },
        { id: 40, category: 'night', url: '/images/gallery/img_4287.jpg', title: 'Evening' },
        { id: 41, category: 'events', url: '/images/gallery/img_6113.jpg', title: 'Event' },
        { id: 42, category: 'events', url: '/images/gallery/img_7011.jpg', title: 'Event' },
        { id: 43, category: 'rooms', url: '/images/gallery/img_7433.jpg', title: 'Guest Room' },
        { id: 44, category: 'rooms', url: '/images/gallery/img_9810.jpg', title: 'Guest Room' },
        { id: 45, category: 'exterior', url: '/images/gallery/img_9902.jpg', title: 'Exterior' },
        { id: 46, category: 'exterior', url: '/images/gallery/img_9905.jpg', title: 'Exterior' },
        { id: 47, category: 'dining', url: '/images/gallery/img_9912.jpg', title: 'Grill & Games' },
        { id: 48, category: 'dining', url: '/images/gallery/img_9915.jpg', title: 'Grill & Games' },
        { id: 49, category: 'fitness', url: '/images/gallery/img_9917.jpg', title: 'Activity' },
        { id: 50, category: 'waterfront', url: '/images/gallery/img_9921.jpg', title: 'Lake View' },
        { id: 51, category: 'night', url: '/images/gallery/img_9941.jpg', title: 'Night Scene' },
        { id: 52, category: 'events', url: '/images/gallery/img_9944.jpg', title: 'Celebration' },
        { id: 53, category: 'events', url: '/images/gallery/img_9948.jpg', title: 'Celebration' },
        { id: 54, category: 'rooms', url: '/images/gallery/img_9949.jpg', title: 'Suite' },
        { id: 55, category: 'exterior', url: '/images/gallery/img_9951.jpg', title: 'Building' },
        { id: 56, category: 'dining', url: '/images/gallery/img_9966.jpg', title: 'Restaurant' },
        { id: 57, category: 'waterfront', url: '/images/gallery/img_9979.jpg', title: 'Port' }
    ];

    const filteredImages = activeCategory === 'all'
        ? images
        : images.filter(img => img.category === activeCategory);

    return (
        <div className="gallery-page">
            {/* Hero Section */}
            <section className="gallery-hero">
                <div className="gallery-hero-overlay"></div>
                <div className="gallery-hero-content">
                    <h1>Gallery</h1>
                    <p>Explore the beauty of Ariel Broadway Hotel</p>
                </div>
            </section>

            {/* Gallery Section */}
            <section className="gallery-section">
                <div className="container">
                    {/* Category Filter */}
                    <div className="gallery-filters">
                        {categories.map(category => (
                            <button
                                key={category.id}
                                className={`filter-btn ${activeCategory === category.id ? 'active' : ''}`}
                                onClick={() => setActiveCategory(category.id)}
                            >
                                {category.name}
                            </button>
                        ))}
                    </div>

                    {/* Image Grid */}
                    <div className="gallery-grid">
                        {filteredImages.map(image => (
                            <div key={image.id} className="gallery-item">
                                <img src={image.url} alt={image.title} />
                                <div className="gallery-item-overlay">
                                    <h3>{image.title}</h3>
                                </div>
                            </div>
                        ))}
                    </div>
                </div>
            </section>
        </div>
    );
};

export default Gallery;
