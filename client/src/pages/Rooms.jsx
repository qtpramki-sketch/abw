import RoomCard from '../components/RoomCard';
import { rooms } from '../data/rooms';
import './Rooms.css';

const Rooms = () => {
    return (
        <div className="rooms-page">
            <div className="rooms-header">
                <h1>Our Rooms & Suites</h1>
                <p>Choose from our selection of luxurious accommodations.</p>
            </div>
            <div className="rooms-grid">
                {rooms.map(room => (
                    <RoomCard key={room.id} room={room} />
                ))}
            </div>
        </div>
    );
};

export default Rooms;
