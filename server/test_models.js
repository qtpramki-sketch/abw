// Test script to verify models are loading correctly
const { Room, Booking, Contact } = require('./models');

console.log('Room model:', Room);
console.log('Room.findAll:', typeof Room.findAll);
console.log('Room.find:', typeof Room.find);

async function test() {
    try {
        const rooms = await Room.findAll();
        console.log('✅ Found rooms:', rooms.length);
        console.log(rooms);
    } catch (error) {
        console.error('❌ Error:', error.message);
        console.error('Full error:', error);
    }
    process.exit(0);
}

test();
