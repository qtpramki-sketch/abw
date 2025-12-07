const { sequelize } = require('../config/database');
const Room = require('./Room');
const Booking = require('./Booking');
const Contact = require('./Contact');
const User = require('./User');

// Define associations
Booking.belongsTo(Room, {
    foreignKey: 'roomId',
    as: 'room'
});

Room.hasMany(Booking, {
    foreignKey: 'roomId',
    as: 'bookings'
});

// Sync database (creates tables if they don't exist)
const syncDatabase = async (force = false) => {
    try {
        await sequelize.sync({ force }); // force: true will drop existing tables
        console.log('✅ Database synchronized successfully');
    } catch (error) {
        console.error('❌ Error synchronizing database:', error);
        throw error;
    }
};

module.exports = {
    sequelize,
    Room,
    Booking,
    Contact,
    User,
    syncDatabase
};
