import Layout from '@/components/Layout';
import Link from 'next/link';

// Mock data - in real app, fetch from API
const rooms = [
    {
        id: 1,
        title: "River View King",
        description: "Enjoy stunning views of the Black River from this spacious room featuring a king-sized bed, modern amenities, and elegant decor.",
        price: "$189/night",
        amenities: ["King Bed", "River View", "Free Wi-Fi", "Smart TV", "Coffee Maker"],
        image: "/placeholder-room-1.jpg"
    },
    {
        id: 2,
        title: "Lake View Double Queen",
        description: "Perfect for families or groups, this room offers two queen beds and panoramic views of Lake Erie.",
        price: "$209/night",
        amenities: ["2 Queen Beds", "Lake View", "Free Wi-Fi", "Smart TV", "Mini Fridge"],
        image: "/placeholder-room-2.jpg"
    },
    {
        id: 3,
        title: "Lakeview King Suite",
        description: "Our premier suite featuring a separate living area, king bedroom, and the best views in the hotel.",
        price: "$289/night",
        amenities: ["King Bed", "Living Area", "Lake View", "Kitchenette", "Luxury Bath"],
        image: "/placeholder-room-3.jpg"
    }
];

export default function Rooms() {
    return (
        <Layout>
            <div className="bg-gray-50 min-h-screen py-12">
                <div className="container mx-auto px-4">
                    <h1 className="text-4xl md:text-5xl font-serif font-bold text-center mb-4 text-gray-900">Rooms & Suites</h1>
                    <p className="text-center text-gray-600 mb-12 max-w-2xl mx-auto">
                        Experience comfort and elegance in our beautifully appointed rooms, each designed to provide a relaxing retreat.
                    </p>

                    <div className="grid grid-cols-1 gap-12">
                        {rooms.map((room) => (
                            <div key={room.id} className="bg-white rounded-lg shadow-lg overflow-hidden flex flex-col md:flex-row">
                                <div className="md:w-1/2 h-64 md:h-auto bg-gray-300 relative">
                                    {/* Image placeholder */}
                                    <div className="absolute inset-0 flex items-center justify-center text-gray-500">
                                        Image: {room.title}
                                    </div>
                                </div>
                                <div className="md:w-1/2 p-8 flex flex-col justify-center">
                                    <h2 className="text-3xl font-serif font-bold mb-4 text-gray-800">{room.title}</h2>
                                    <p className="text-gray-600 mb-6 leading-relaxed">{room.description}</p>

                                    <div className="mb-6">
                                        <h3 className="font-bold mb-2 text-gray-700">Amenities:</h3>
                                        <div className="flex flex-wrap gap-2">
                                            {room.amenities.map((amenity, index) => (
                                                <span key={index} className="bg-gray-100 text-gray-600 px-3 py-1 rounded-full text-sm">
                                                    {amenity}
                                                </span>
                                            ))}
                                        </div>
                                    </div>

                                    <div className="flex items-center justify-between mt-auto">
                                        <span className="text-2xl font-bold text-blue-600">{room.price}</span>
                                        <a
                                            href="https://direct-book.com/properties/arielbroadwayhoteldirect"
                                            target="_blank"
                                            rel="noopener noreferrer"
                                            className="bg-blue-600 hover:bg-blue-700 text-white px-6 py-3 rounded transition"
                                        >
                                            Book Now
                                        </a>
                                    </div>
                                </div>
                            </div>
                        ))}
                    </div>
                </div>
            </div>
        </Layout>
    );
}
