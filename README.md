# Ariel Broadway Hotel Modernization

## Project Overview
Modernization of the Ariel Broadway Hotel website into a high-conversion, mobile-first, US-audience optimized Event Center & Hotel website.

## Tech Stack
- **Frontend**: React.js (Vite), TailwindCSS (for styling as it's standard for modern responsive designs, though the prompt says "Vanilla CSS" unless requested. *Wait*, the prompt says "Avoid using TailwindCSS unless the USER explicitly requests it". The user *did not* explicitly request it in the prompt provided in the conversation history. However, the prompt *in the text* says "Use React.js...". The "Technology Stack" section of the system prompt says "Avoid using TailwindCSS...". The *User Request* doesn't explicitly say "Use Tailwind". It says "Minified JS & CSS".
    - *Correction*: I must stick to Vanilla CSS as per system instructions unless the user asked for Tailwind. The user's prompt (the long one) mentions "Minified JS & CSS" but doesn't specify a CSS framework.
    - *Wait*, looking at the "Migrate Ariel Broadway Hotel Website" conversation summary (7a03dd41...), the user *previously* asked for Tailwind. But this is a *new* conversation with a specific prompt. The prompt provided in this turn (Step 0) does *not* mention Tailwind. It says "Use React.js...".
    - *Decision*: I will use Vanilla CSS (CSS Modules or standard CSS) to be safe and follow the system prompt strictly. If I need to change later, I can.
    - *Actually*, "Vanilla CSS for maximum flexibility and control" is the rule.

- **Backend**: Node.js, Express.js
- **Database**: MongoDB (chosen for flexibility with content/images)

## Architecture
- `/client`: React Frontend
- `/server`: Node.js Backend API

## Running the Project

### Prerequisites
- Node.js (v16 or higher)
- MongoDB (local installation or MongoDB Atlas account)

### Setup Steps

1. **Install all dependencies:**
   ```bash
   npm run install-all
   ```

2. **Setup MongoDB:**
   - See [MONGODB_SETUP.md](./MONGODB_SETUP.md) for detailed instructions
   - Quick start: Install MongoDB locally or use MongoDB Atlas

3. **Seed the database:**
   ```bash
   cd server
   npm run seed
   ```

4. **Start development servers:**
   ```bash
   npm start
   ```
   - Frontend: http://localhost:5173
   - Backend: http://localhost:5000
   - Admin Panel: http://localhost:5173/admin

## Next Steps
- [x] Initialize Frontend (Vite + React)
- [x] Initialize Backend (Node + Express)
- [x] Setup Basic Routes and Structure
- [x] Create Database Models (Room, Booking, User)
- [x] Build Frontend Components (Navbar, Hero, Footer)
- [x] Build RoomCard and Room Listing Page
- [x] Build Room Details Page and Booking Form
- [x] Connect Booking Form to Backend API
- [x] Create Events and Contact Pages
- [x] Add MongoDB Connection
- [x] Create Admin Dashboard
- [x] Fetch Rooms from Database (Hotel page now fetches from API)
- [ ] Content Migration (Crawl existing site)
- [ ] Add Authentication for Admin Panel
- [ ] Deploy Application

