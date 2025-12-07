# MongoDB Setup Guide

## Option 1: Local MongoDB (Recommended for Development)

### Windows Installation:
1. Download MongoDB Community Server from: https://www.mongodb.com/try/download/community
2. Run the installer and follow the setup wizard
3. MongoDB will start automatically as a Windows service
4. Verify installation by opening Command Prompt and typing: `mongosh`

### After Installation:
The server is already configured to connect to `mongodb://localhost:27017/ariel_broadway_hotel`

## Option 2: MongoDB Atlas (Cloud - Free Tier)

1. Go to https://www.mongodb.com/cloud/atlas/register
2. Create a free account
3. Create a new cluster (M0 Free tier)
4. Click "Connect" → "Connect your application"
5. Copy the connection string
6. Update `server/.env` file:
   ```
   MONGO_URI=mongodb+srv://username:password@cluster.mongodb.net/ariel_broadway_hotel
   ```

## Seeding the Database

Once MongoDB is running, seed the database with sample rooms:

```bash
cd server
npm run seed
```

This will:
- Clear existing rooms
- Add 4 sample rooms to the database
- Display confirmation

## Verifying the Setup

1. Start the server: `npm start` (from root directory)
2. Check the console for: `✅ MongoDB Connected`
3. Visit: http://localhost:5000/api/rooms
4. You should see the room data in JSON format

## Troubleshooting

### Error: "MongoDB Connection Error"
- **Local MongoDB**: Make sure MongoDB service is running
  - Windows: Check Services → MongoDB Server
  - Or run: `mongod` in a terminal
  
- **MongoDB Atlas**: 
  - Check your connection string
  - Whitelist your IP address in Atlas Network Access
  - Verify username/password

### Error: "connect ECONNREFUSED"
- MongoDB is not running. Start the MongoDB service.

## Admin Dashboard

Access the admin panel at: http://localhost:5173/admin

Features:
- View all bookings
- See booking statistics
- Monitor revenue
- Check booking status
