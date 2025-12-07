# Deployment Guide

## 🚀 Deploying Ariel Broadway Hotel

This guide covers deploying your application to production.

## Architecture Overview

```
Frontend (Vercel) → Backend (Render/Railway) → Database (MongoDB Atlas)
```

---

## 1️⃣ Database: MongoDB Atlas (Free Tier)

### Setup
1. Go to https://www.mongodb.com/cloud/atlas/register
2. Create a free account
3. Create a new cluster (M0 Free tier - 512MB)
4. Click "Database Access" → Add user with password
5. Click "Network Access" → Add IP: `0.0.0.0/0` (allow all)
6. Click "Connect" → "Connect your application"
7. Copy the connection string

### Configuration
Your connection string will look like:
```
mongodb+srv://username:password@cluster0.xxxxx.mongodb.net/ariel_broadway_hotel
```

---

## 2️⃣ Backend: Render (Free Tier)

### Prerequisites
- Push your code to GitHub
- Have MongoDB Atlas connection string ready

### Deployment Steps

1. **Go to https://render.com** and sign up

2. **Create New Web Service**
   - Click "New +" → "Web Service"
   - Connect your GitHub repository
   - Select the `abw_new` repository

3. **Configure Service**
   ```
   Name: ariel-broadway-api
   Region: Choose closest to your users
   Branch: main
   Root Directory: server
   Runtime: Node
   Build Command: npm install
   Start Command: npm start
   ```

4. **Add Environment Variables**
   - Click "Environment" tab
   - Add variables:
     ```
     PORT=5000
     MONGO_URI=mongodb+srv://username:password@cluster0.xxxxx.mongodb.net/ariel_broadway_hotel
     NODE_ENV=production
     ```

5. **Deploy**
   - Click "Create Web Service"
   - Wait for deployment (5-10 minutes)
   - Note your API URL: `https://ariel-broadway-api.onrender.com`

6. **Seed the Database**
   - After deployment, go to "Shell" tab
   - Run: `npm run seed`

### Alternative: Railway

1. Go to https://railway.app
2. Click "Start a New Project" → "Deploy from GitHub"
3. Select your repository
4. Add environment variables (same as above)
5. Railway will auto-detect Node.js and deploy

---

## 3️⃣ Frontend: Vercel (Free Tier)

### Prerequisites
- Backend deployed and URL noted
- Code pushed to GitHub

### Deployment Steps

1. **Go to https://vercel.com** and sign up with GitHub

2. **Import Project**
   - Click "Add New" → "Project"
   - Select your `abw_new` repository
   - Click "Import"

3. **Configure Project**
   ```
   Framework Preset: Vite
   Root Directory: client
   Build Command: npm run build
   Output Directory: dist
   Install Command: npm install
   ```

4. **Add Environment Variables**
   - Click "Environment Variables"
   - Add:
     ```
     VITE_API_URL=https://ariel-broadway-api.onrender.com
     ```

5. **Update API Calls in Code**
   
   Before deploying, update all API calls to use environment variable:
   
   **client/src/components/BookingForm.jsx:**
   ```javascript
   const API_URL = import.meta.env.VITE_API_URL || 'http://localhost:5000';
   
   const response = await fetch(`${API_URL}/api/bookings`, {
     method: 'POST',
     // ... rest of code
   });
   ```
   
   **client/src/pages/Admin.jsx:**
   ```javascript
   const API_URL = import.meta.env.VITE_API_URL || 'http://localhost:5000';
   
   const response = await fetch(`${API_URL}/api/bookings`);
   ```

6. **Deploy**
   - Click "Deploy"
   - Wait for build (2-5 minutes)
   - Your site will be live at: `https://your-project.vercel.app`

7. **Custom Domain (Optional)**
   - Go to "Settings" → "Domains"
   - Add your custom domain
   - Update DNS records as instructed

---

## 4️⃣ Post-Deployment Checklist

### Backend (Render/Railway)
- [ ] API is accessible at your URL
- [ ] MongoDB connection is working
- [ ] Database is seeded with rooms
- [ ] CORS is configured to allow frontend domain
- [ ] Environment variables are set

### Frontend (Vercel)
- [ ] Site loads correctly
- [ ] All pages are accessible
- [ ] API calls work (check browser console)
- [ ] Booking form submits successfully
- [ ] Admin panel shows bookings
- [ ] Mobile responsive

### Database (MongoDB Atlas)
- [ ] Connection from backend works
- [ ] Sample rooms are present
- [ ] Bookings are being saved
- [ ] IP whitelist includes `0.0.0.0/0`

---

## 5️⃣ Update CORS for Production

**server/index.js:**
```javascript
const cors = require('cors');

const allowedOrigins = [
  'http://localhost:5173',
  'https://your-project.vercel.app',
  'https://www.arielbroadwayhotel.com' // if using custom domain
];

app.use(cors({
  origin: function(origin, callback) {
    if (!origin || allowedOrigins.indexOf(origin) !== -1) {
      callback(null, true);
    } else {
      callback(new Error('Not allowed by CORS'));
    }
  },
  credentials: true
}));
```

Commit and push this change to trigger redeployment.

---

## 6️⃣ Monitoring & Maintenance

### Render Dashboard
- Monitor server logs
- Check for errors
- View deployment history

### Vercel Dashboard
- View build logs
- Monitor analytics
- Check performance

### MongoDB Atlas
- Monitor database usage
- View connection logs
- Check storage limits (512MB on free tier)

---

## 🔒 Security Recommendations

### Before Going Live:

1. **Add Admin Authentication**
   - Don't leave `/admin` publicly accessible
   - Implement JWT-based login

2. **Environment Variables**
   - Never commit `.env` files
   - Use platform environment variables

3. **Rate Limiting**
   ```bash
   npm install express-rate-limit
   ```
   Add to server:
   ```javascript
   const rateLimit = require('express-rate-limit');
   
   const limiter = rateLimit({
     windowMs: 15 * 60 * 1000, // 15 minutes
     max: 100 // limit each IP to 100 requests per windowMs
   });
   
   app.use('/api/', limiter);
   ```

4. **Input Validation**
   ```bash
   npm install express-validator
   ```

5. **HTTPS Only**
   - Render and Vercel provide this automatically

---

## 💰 Cost Breakdown

| Service | Free Tier | Limits |
|---------|-----------|--------|
| MongoDB Atlas | ✅ Free | 512MB storage |
| Render | ✅ Free | Sleeps after 15min inactivity |
| Vercel | ✅ Free | 100GB bandwidth/month |
| **Total** | **$0/month** | Good for development/small sites |

### Upgrading (When Needed)
- **MongoDB Atlas**: $9/month for 2GB
- **Render**: $7/month for always-on server
- **Vercel**: Free tier usually sufficient

---

## 🐛 Common Deployment Issues

### "Cannot connect to database"
- Check MongoDB Atlas IP whitelist
- Verify connection string in environment variables
- Ensure username/password are correct

### "API calls failing from frontend"
- Check CORS configuration
- Verify API_URL environment variable
- Check browser console for errors

### "Render service sleeping"
- Free tier sleeps after 15 minutes
- First request after sleep takes ~30 seconds
- Upgrade to paid plan for always-on

### "Build failed on Vercel"
- Check build logs
- Ensure all dependencies are in package.json
- Verify build command is correct

---

## 📞 Support Resources

- **Render**: https://render.com/docs
- **Vercel**: https://vercel.com/docs
- **MongoDB Atlas**: https://docs.atlas.mongodb.com

---

## ✅ Deployment Complete!

Once deployed, your site will be:
- 🌍 Accessible worldwide
- 📱 Mobile-friendly
- ⚡ Fast and cached
- 🔒 HTTPS secure
- 💾 Data persistent

**Live URLs:**
- Frontend: `https://your-project.vercel.app`
- Backend: `https://ariel-broadway-api.onrender.com`
- Admin: `https://your-project.vercel.app/admin`
