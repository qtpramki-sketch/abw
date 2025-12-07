import { Link } from 'react-router-dom';
import './RoomCard.css';

const RoomCard = ({ room }) => {
    return (
        <div className="room-card">
            <div className="room-image-container">
                <img src={room.image} alt={room.name} className="room-image" />
                {room.isFeatured && <span className="featured-tag">Featured</span>}
            </div>
            <div className="room-details">
                <h3 className="room-name">{room.name}</h3>
                <p className="room-description">{room.description.substring(0, 100)}...</p>
                <div className="room-info">
                    <span>Capacity: {room.capacity} Guests</span>
                    <span className="room-price">${room.price} / Night</span>
                </div>
                <Link to={`/rooms/${room.id}`} className="btn-view-room">
                    View Details
                </Link>
            </div>
        </div>
    );
};

export default RoomCard;
