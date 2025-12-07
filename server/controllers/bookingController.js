const { Booking, Room } = require('../models');

// @desc    Create a new booking
// @route   POST /api/bookings
// @access  Public
exports.createBooking = async (req, res) => {
    try {
        const {
            guestName,
            guestEmail,
            guestPhone,
            room,
            checkInDate,
            checkOutDate,
            totalPrice,
            guests
        } = req.body;

        // Simple validation
        if (!guestName || !guestEmail || !room || !checkInDate || !checkOutDate) {
            return res.status(400).json({ message: 'Please provide all required fields' });
        }

        const booking = await Booking.create({
            guestName,
            guestEmail,
            guestPhone,
            roomId: room, // This should be the Room ID
            checkInDate,
            checkOutDate,
            totalPrice,
            guests
        });

        res.status(201).json(booking);
    } catch (error) {
        console.error('Error creating booking:', error);
        res.status(500).json({ message: 'Server Error', error: error.message });
    }
};

// @desc    Get all bookings
// @route   GET /api/bookings
// @access  Private (Admin only - to be implemented)
exports.getBookings = async (req, res) => {
    try {
        const bookings = await Booking.findAll({
            include: [{
                model: Room,
                as: 'room',
                attributes: ['id', 'name', 'type']
            }],
            order: [['created_at', 'DESC']]
        });
        res.json(bookings);
    } catch (error) {
        res.status(500).json({ message: 'Server Error', error: error.message });
    }
};

// @desc    Get booking by ID
// @route   GET /api/bookings/:id
// @access  Private
exports.getBookingById = async (req, res) => {
    try {
        const booking = await Booking.findByPk(req.params.id, {
            include: [{
                model: Room,
                as: 'room'
            }]
        });

        if (!booking) {
            return res.status(404).json({ message: 'Booking not found' });
        }

        res.json(booking);
    } catch (error) {
        res.status(500).json({ message: 'Server Error', error: error.message });
    }
};

// @desc    Update booking status
// @route   PUT /api/bookings/:id
// @access  Private (Admin only)
exports.updateBooking = async (req, res) => {
    try {
        const [updated] = await Booking.update(req.body, {
            where: { id: req.params.id }
        });

        if (!updated) {
            return res.status(404).json({ message: 'Booking not found' });
        }

        const booking = await Booking.findByPk(req.params.id);
        res.json(booking);
    } catch (error) {
        res.status(500).json({ message: 'Server Error', error: error.message });
    }
};
