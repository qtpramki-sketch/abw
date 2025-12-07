const express = require('express');
const router = express.Router();
const {
    createContact,
    getContacts,
    getContactById,
    updateContactStatus,
    deleteContact
} = require('../controllers/contactController');

// Public route - Submit contact form
router.post('/', createContact);

// Admin routes - Manage contact submissions
router.get('/', getContacts);
router.get('/:id', getContactById);
router.put('/:id', updateContactStatus);
router.delete('/:id', deleteContact);

module.exports = router;
