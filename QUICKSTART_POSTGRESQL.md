# 🚀 Quick Start Guide - PostgreSQL Migration

## ✅ Migration Complete!

Your project has been successfully migrated from **MongoDB to PostgreSQL**!

---

## 📋 Setup Steps (3 Simple Commands)

### Step 1: Update Database Password

Edit `server/.env` and update your PostgreSQL password:

```env
DB_PASSWORD=your_actual_postgres_password
```

### Step 2: Create Database

```bash
cd server
npm run setup
```

This will create the `ariel_broadway_hotel` database.

### Step 3: Seed Sample Data

```bash
npm run seed
```

This will create tables and insert sample rooms, including event spaces.

### Step 4: Start the Server

```bash
npm start
```

Or for development mode:

```bash
npm run dev
```

---

## 🎯 That's It!

Your server should now be running on `http://localhost:5000` with PostgreSQL!

---

## 🧪 Test the API

Open your browser or use curl:

```bash
# Get all rooms
curl http://localhost:5000/api/rooms

# Get specific room
curl http://localhost:5000/api/rooms/1
```

---

## ⚠️ Troubleshooting

### "Unable to connect to PostgreSQL"

1. Check if PostgreSQL is running:
   ```powershell
   Get-Service -Name postgresql*
   ```

2. Verify password in `server/.env`

3. Make sure database exists:
   ```bash
   npm run setup
   ```

### "Authentication failed"

- Double-check `DB_USER` and `DB_PASSWORD` in `.env`
- Default user is usually `postgres`

---

## 📚 More Details

See `POSTGRESQL_SETUP.md` for comprehensive documentation.

---

## 🎉 What's New?

- ✅ PostgreSQL database with Sequelize ORM
- ✅ Proper relational data model
- ✅ Foreign key relationships
- ✅ Array and ENUM support
- ✅ Auto-sync database tables
- ✅ Sample data including event spaces

Happy coding! 🚀
