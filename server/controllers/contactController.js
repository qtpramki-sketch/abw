const { Contact } = require('../models');
const { Op } = require('sequelize');

// @desc    Submit contact form
// @route   POST /api/contacts
// @access  Public
exports.createContact = async (req, res) => {
    try {
        const { name, email, phone, subject, message } = req.body;

        // Validate required fields
        if (!name || !email || !subject || !message) {
            return res.status(400).json({
                message: 'Please provide all required fields (name, email, subject, message)'
            });
        }

        // Create contact submission
        const contact = await Contact.create({
            name,
            email,
            phone,
            subject,
            message
        });

        res.status(201).json({
            message: 'Thank you for contacting us! We will get back to you soon.',
            contact
        });
    } catch (error) {
        console.error('Contact submission error:', error);
        res.status(500).json({
            message: 'Failed to submit contact form. Please try again later.',
            error: error.message
        });
    }
};

// @desc    Get all contact submissions
// @route   GET /api/contacts
// @access  Private (Admin only)
exports.getContacts = async (req, res) => {
    try {
        const { status } = req.query;

        // Filter by status if provided
        const whereClause = status ? { status } : {};

        const contacts = await Contact.findAll({
            where: whereClause,
            order: [['created_at', 'DESC']]
        });

        res.json({
            count: contacts.length,
            contacts
        });
    } catch (error) {
        console.error('Get contacts error:', error);
        res.status(500).json({
            message: 'Failed to retrieve contacts',
            error: error.message
        });
    }
};

// @desc    Get single contact by ID
// @route   GET /api/contacts/:id
// @access  Private (Admin only)
exports.getContactById = async (req, res) => {
    try {
        const contact = await Contact.findByPk(req.params.id);

        if (!contact) {
            return res.status(404).json({ message: 'Contact not found' });
        }

        res.json(contact);
    } catch (error) {
        console.error('Get contact error:', error);
        res.status(500).json({
            message: 'Failed to retrieve contact',
            error: error.message
        });
    }
};

// @desc    Update contact status
// @route   PUT /api/contacts/:id
// @access  Private (Admin only)
exports.updateContactStatus = async (req, res) => {
    try {
        const { status } = req.body;

        if (!['new', 'read', 'replied', 'archived'].includes(status)) {
            return res.status(400).json({
                message: 'Invalid status. Must be: new, read, replied, or archived'
            });
        }

        const [updated] = await Contact.update(
            { status },
            { where: { id: req.params.id } }
        );

        if (!updated) {
            return res.status(404).json({ message: 'Contact not found' });
        }

        const contact = await Contact.findByPk(req.params.id);

        res.json({
            message: 'Contact status updated successfully',
            contact
        });
    } catch (error) {
        console.error('Update contact error:', error);
        res.status(500).json({
            message: 'Failed to update contact',
            error: error.message
        });
    }
};

// @desc    Delete contact
// @route   DELETE /api/contacts/:id
// @access  Private (Admin only)
exports.deleteContact = async (req, res) => {
    try {
        const deleted = await Contact.destroy({
            where: { id: req.params.id }
        });

        if (!deleted) {
            return res.status(404).json({ message: 'Contact not found' });
        }

        res.json({ message: 'Contact deleted successfully' });
    } catch (error) {
        console.error('Delete contact error:', error);
        res.status(500).json({
            message: 'Failed to delete contact',
            error: error.message
        });
    }
};
