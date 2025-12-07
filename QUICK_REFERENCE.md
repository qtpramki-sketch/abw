# Quick Reference Guide

## 🚀 Getting Started

### First Time Setup
```bash
# 1. Install dependencies
npm run install-all

# 2. Setup MongoDB (see MONGODB_SETUP.md)
# Install MongoDB locally OR use MongoDB Atlas

# 3. Seed the database
cd server
npm run seed
cd ..

# 4. Start the application
npm start
```

## 📍 Important URLs

- **Frontend**: http://localhost:5173
- **Backend API**: http://localhost:5000
- **Admin Dashboard**: http://localhost:5173/admin

## 🔗 API Endpoints

### Rooms
- `GET /api/rooms` - Get all rooms
- `GET /api/rooms/:id` - Get room by ID
- `POST /api/rooms` - Create new room
- `PUT /api/rooms/:id` - Update room
- `DELETE /api/rooms/:id` - Delete room

### Bookings
- `GET /api/bookings` - Get all bookings
- `POST /api/bookings` - Create new booking

## 📁 Project Structure

```
abw_new/
├── client/                    # React Frontend
│   ├── src/
│   │   ├── components/       # Navbar, Footer, RoomCard, BookingForm
│   │   ├── pages/            # Home, Rooms, RoomDetails, Events, Contact, Admin
│   │   ├── data/             # rooms.js (mock data)
│   │   └── App.jsx
│   └── package.json
│
├── server/                    # Node.js Backend
│   ├── controllers/          # roomController, bookingController
│   ├── models/               # Room, Booking, User
│   ├── routes/               # api, rooms, bookings
│   ├── index.js              # Server entry point
│   ├── seed.js               # Database seeding script
│   └── package.json
│
└── package.json              # Root scripts
```

## 🎨 Design System

### Colors
```css
--primary-gold: #c0a062
--dark: #333
--light-bg: #f9f9f9
--white: #fff
```

### Fonts
- **Headings**: Playfair Display (serif)
- **Body**: Inter (sans-serif)

## 🛠️ Common Commands

```bash
# Start both frontend and backend
npm start

# Install all dependencies
npm run install-all

# Seed database with sample rooms
cd server && npm run seed

# Run only frontend
cd client && npm run dev

# Run only backend
cd server && npm start
```

## 📊 Admin Dashboard Features

Access at: http://localhost:5173/admin

- View all bookings in a table
- See booking statistics (total, pending, confirmed)
- Monitor total revenue
- Filter by booking status
- No authentication required (add later for production)

## 🔐 Environment Variables

Create `server/.env`:
```env
PORT=5000
MONGO_URI=mongodb://localhost:27017/ariel_broadway_hotel
# OR for MongoDB Atlas:
# MONGO_URI=mongodb+srv://username:password@cluster.mongodb.net/ariel_broadway_hotel
```

## 🐛 Troubleshooting

### MongoDB Connection Issues
```bash
# Check if MongoDB is running
mongosh

# Start MongoDB service (Windows)
net start MongoDB

# Verify connection string in server/.env
```

### Port Already in Use
```bash
# Kill process on port 5000 (backend)
npx kill-port 5000

# Kill process on port 5173 (frontend)
npx kill-port 5173
```

### Dependencies Issues
```bash
# Clear node_modules and reinstall
rm -rf node_modules client/node_modules server/node_modules
npm run install-all
```

## 📝 Next Development Steps

1. **Connect Frontend to Database**
   - Update `client/src/pages/Rooms.jsx` to fetch from API
   - Replace mock data with real database queries

2. **Add Authentication**
   - Install `bcryptjs` and `jsonwebtoken`
   - Create login page for admin
   - Protect admin routes

3. **Email Notifications**
   - Install `nodemailer`
   - Send confirmation emails on booking

4. **Payment Integration**
   - Add Stripe or PayPal
   - Process payments before confirming bookings

5. **Deployment**
   - Frontend: Vercel
   - Backend: Render or Railway
   - Database: MongoDB Atlas
