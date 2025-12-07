const { sequelize, Room, syncDatabase } = require('./models');
require('dotenv').config();

// Sample room data
const rooms = [
    {
        name: 'River View King Room Non-Smoking',
        type: 'Room',
        description: 'The Riverview King room has a King bed, microwave and mini refrigerator. Experience beautiful views of the Black River, Black River Landing and the Bascule Bridge.',
        price: 150,
        capacity: 2,
        amenities: ['King Bed', 'Microwave', 'Mini Refrigerator', 'River View', 'Non-Smoking', 'Free Wi-Fi'],
        images: ['/images/rooms/room_king_river_view.jpg'],
        isFeatured: false,
        slug: 'river-view-king-room'
    },
    {
        name: 'Lake View Double Queen Room Non-Smoking',
        type: 'Room',
        description: 'The large Lakeview Double Queen room has two Queen Beds, microwave and mini refrigerator. Experience beautiful views of Lake Erie, the Lorain Lighthouse and spectacular sunsets from the Lakeview QQ rooms.',
        price: 180,
        capacity: 4,
        amenities: ['2 Queen Beds', 'Microwave', 'Mini Refrigerator', 'Lake View', 'Non-Smoking', 'Free Wi-Fi'],
        images: ['/images/rooms/room_double_queen.jpg'],
        isFeatured: true,
        slug: 'lake-view-double-queen'
    },
    {
        name: 'Lakeview King Suite Non-Smoking',
        type: 'Suite',
        description: 'The Lakeview King Suite is equipped with a King bed in a private bedroom, and queen sofa bed and kitchenette in the sitting room. Experience beautiful views of Lake Erie, the Lorain Lighthouse, and spectacular sunsets from the Lakeview King Suites.',
        price: 250,
        capacity: 4,
        amenities: ['King Bed', 'Queen Sofa Bed', 'Kitchenette', 'Private Bedroom', 'Lake View', 'Non-Smoking', 'Free Wi-Fi'],
        images: ['/images/rooms/room_king_lake_view.jpg', '/images/rooms/room_suite_living_area.jpg'],
        isFeatured: true,
        slug: 'lakeview-king-suite'
    }
];

// Connect to PostgreSQL and seed data
const seedDatabase = async () => {
    try {
        // Test connection
        await sequelize.authenticate();
        console.log('✅ PostgreSQL Connected');

        // Sync database (create tables)
        await syncDatabase(true); // force: true will drop and recreate tables
        console.log('🗑️  Database reset and tables created');

        // Insert sample rooms
        await Room.bulkCreate(rooms);
        console.log('✅ Sample rooms added to database');

        console.log('\n📊 Seeded Rooms:');
        rooms.forEach(room => {
            console.log(`  - ${room.name} ($${room.price}${room.type === 'EventSpace' ? '/event' : '/night'})`);
        });

        process.exit(0);
    } catch (error) {
        console.error('❌ Error:', error.message);
        console.error('Full error:', error);
        process.exit(1);
    }
};

seedDatabase();
