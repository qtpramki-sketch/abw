const { DataTypes } = require('sequelize');
const { sequelize } = require('../config/database');

const Booking = sequelize.define('Booking', {
    id: {
        type: DataTypes.INTEGER,
        primaryKey: true,
        autoIncrement: true
    },
    guestName: {
        type: DataTypes.STRING,
        allowNull: false,
        field: 'guest_name'
    },
    guestEmail: {
        type: DataTypes.STRING,
        allowNull: false,
        validate: {
            isEmail: true
        },
        field: 'guest_email'
    },
    guestPhone: {
        type: DataTypes.STRING,
        allowNull: false,
        field: 'guest_phone'
    },
    roomId: {
        type: DataTypes.INTEGER,
        allowNull: false,
        references: {
            model: 'rooms',
            key: 'id'
        },
        field: 'room_id'
    },
    checkInDate: {
        type: DataTypes.DATEONLY,
        allowNull: false,
        field: 'check_in_date'
    },
    checkOutDate: {
        type: DataTypes.DATEONLY,
        allowNull: false,
        field: 'check_out_date'
    },
    totalPrice: {
        type: DataTypes.DECIMAL(10, 2),
        allowNull: false,
        field: 'total_price'
    },
    status: {
        type: DataTypes.ENUM('Pending', 'Confirmed', 'Cancelled'),
        defaultValue: 'Pending'
    },
    paymentStatus: {
        type: DataTypes.ENUM('Pending', 'Paid'),
        defaultValue: 'Pending',
        field: 'payment_status'
    }
}, {
    tableName: 'bookings',
    timestamps: true,
    underscored: true
});

module.exports = Booking;
