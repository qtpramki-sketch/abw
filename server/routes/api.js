const express = require('express');
const router = express.Router();

router.get('/', (req, res) => {
    res.json({ message: 'Welcome to Ariel Broadway Hotel API' });
});

module.exports = router;
