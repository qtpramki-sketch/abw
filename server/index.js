const express = require('express');
const cors = require('cors');
const dotenv = require('dotenv');
const { testConnection } = require('./config/database');
const { syncDatabase } = require('./models');

dotenv.config();

const app = express();
const PORT = process.env.PORT || 5000;

app.use(cors());
app.use(express.json());

const apiRoutes = require('./routes/api');
const bookingRoutes = require('./routes/bookings');
const roomRoutes = require('./routes/rooms');
const contactRoutes = require('./routes/contacts');

// Routes
app.use('/api', apiRoutes);
app.use('/api/bookings', bookingRoutes);
app.use('/api/rooms', roomRoutes);
app.use('/api/contacts', contactRoutes);

app.get('/', (req, res) => {
  res.send('Ariel Broadway Hotel API is running');
});

// Initialize database and start server
const startServer = async () => {
  try {
    // Test PostgreSQL connection
    const isConnected = await testConnection();

    if (isConnected) {
      // Sync database (create tables if they don't exist)
      await syncDatabase(false); // Set to true to drop and recreate tables
      console.log('✅ Database tables synchronized');
    } else {
      console.log('⚠️  Server will continue without database.');
      console.log('⚠️  Please configure PostgreSQL connection in .env file');
    }
  } catch (error) {
    console.error('❌ Database initialization error:', error.message);
    console.log('⚠️  Server will continue without database.');
  }

  // Start server regardless of database connection
  app.listen(PORT, () => {
    console.log(`🚀 Server running on port ${PORT}`);
    console.log(`📍 API available at http://localhost:${PORT}`);
  });
};

startServer();
