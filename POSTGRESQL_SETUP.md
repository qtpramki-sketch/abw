# PostgreSQL Setup Guide

## Migration Complete! ✅

Your Ariel Broadway Hotel project has been successfully migrated from **MongoDB** to **PostgreSQL**.

---

## Prerequisites

1. **PostgreSQL Installed**: Ensure PostgreSQL is installed and running on your machine
2. **Database Created**: Create a database named `ariel_broadway_hotel`

---

## Quick Setup Steps

### 1. Create PostgreSQL Database

Open PostgreSQL command line (psql) or pgAdmin and run:

```sql
CREATE DATABASE ariel_broadway_hotel;
```

Or use the command line:

```bash
# Windows (PowerShell)
psql -U postgres -c "CREATE DATABASE ariel_broadway_hotel;"
```

### 2. Configure Database Credentials

Update the `.env` file in the `server` directory with your PostgreSQL credentials:

```env
PORT=5000

# PostgreSQL Database Configuration
DB_HOST=localhost
DB_PORT=5432
DB_NAME=ariel_broadway_hotel
DB_USER=postgres
DB_PASSWORD=your_postgres_password
```

**Important**: Replace `your_postgres_password` with your actual PostgreSQL password!

### 3. Install Dependencies (Already Done)

The following packages have been installed:
- ✅ `pg` - PostgreSQL client
- ✅ `sequelize` - ORM for PostgreSQL
- ✅ Removed `mongoose` (MongoDB)

### 4. Seed the Database

Run the seed script to populate your database with sample data:

```bash
cd server
npm run seed
```

This will:
- Create all necessary tables (rooms, bookings, contacts)
- Insert sample room data including event spaces
- Display a summary of seeded data

### 5. Start the Server

```bash
npm start
```

Or for development with auto-reload:

```bash
npm run dev
```

---

## What Changed?

### Database Layer
- ✅ **Mongoose → Sequelize**: All models converted to Sequelize
- ✅ **MongoDB → PostgreSQL**: Database engine changed
- ✅ **Schema Updates**: Proper PostgreSQL data types (ARRAY, ENUM, DECIMAL)

### Models Updated
- ✅ `Room.js` - Sequelize model with PostgreSQL types
- ✅ `Booking.js` - Foreign key relationship to Room
- ✅ `Contact.js` - Validation rules preserved

### Controllers Updated
- ✅ `roomController.js` - Sequelize queries (findAll, findByPk, create, update, destroy)
- ✅ `bookingController.js` - Includes Room relationship
- ✅ `contactController.js` - Proper where clauses

### Configuration
- ✅ `config/database.js` - PostgreSQL connection with pooling
- ✅ `models/index.js` - Model relationships and sync
- ✅ `server/index.js` - Auto-sync database on startup
- ✅ `.env` - PostgreSQL credentials

---

## Database Schema

### Tables Created

1. **rooms**
   - id (PRIMARY KEY, AUTO INCREMENT)
   - name, type, description, price, capacity
   - amenities (ARRAY), images (ARRAY)
   - is_featured, slug (UNIQUE)
   - created_at, updated_at

2. **bookings**
   - id (PRIMARY KEY, AUTO INCREMENT)
   - guest_name, guest_email, guest_phone
   - room_id (FOREIGN KEY → rooms.id)
   - check_in_date, check_out_date
   - total_price, status, payment_status
   - created_at, updated_at

3. **contacts**
   - id (PRIMARY KEY, AUTO INCREMENT)
   - name, email, phone, subject, message
   - status (ENUM: new, read, replied, archived)
   - created_at, updated_at

---

## Troubleshooting

### Connection Error
If you see: `Unable to connect to PostgreSQL`

1. Ensure PostgreSQL is running:
   ```bash
   # Check if PostgreSQL service is running
   Get-Service -Name postgresql*
   ```

2. Verify credentials in `.env` file
3. Check if database exists:
   ```bash
   psql -U postgres -l
   ```

### Authentication Failed
- Update `DB_USER` and `DB_PASSWORD` in `.env`
- Default PostgreSQL user is usually `postgres`

### Port Already in Use
- Change `DB_PORT` in `.env` if PostgreSQL is running on a different port

---

## API Endpoints (Unchanged)

All API endpoints remain the same:

- `GET /api/rooms` - Get all rooms
- `GET /api/rooms/:id` - Get room by ID
- `POST /api/bookings` - Create booking
- `GET /api/bookings` - Get all bookings
- `POST /api/contacts` - Submit contact form
- `GET /api/contacts` - Get all contacts

---

## Next Steps

1. ✅ Update `.env` with your PostgreSQL password
2. ✅ Create the database: `CREATE DATABASE ariel_broadway_hotel;`
3. ✅ Run seed script: `npm run seed`
4. ✅ Start server: `npm start`
5. ✅ Test the API endpoints

---

## Benefits of PostgreSQL

✨ **ACID Compliance**: Better data integrity
✨ **Advanced Features**: JSON support, full-text search, arrays
✨ **Performance**: Better for complex queries and joins
✨ **Scalability**: Handles large datasets efficiently
✨ **Reliability**: Industry-standard relational database

---

Need help? Check the server logs for detailed error messages!
