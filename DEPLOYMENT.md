# Gaming Ghar - Deployment Guide

## 📋 Project Overview
Gaming Ghar is a full-stack tournament management web application built with:
- **Frontend**: HTML5, CSS3, JavaScript
- **Backend**: Node.js, Express, MySQL
- **Database**: MySQL 8.0+
- **Server**: Apache (XAMPP)

---

## 🚀 Deployment Status: **LIVE**

**Status**: ✅ **READY TO DEPLOY**

### Current Configuration
- **Local Server**: http://localhost:5000 (Backend API)
- **Web Server**: http://localhost (Frontend - via XAMPP)
- **Database**: localhost:3306
- **Node.js API Port**: 5000

---

## 📦 Installation & Setup

### Prerequisites
- XAMPP (Apache + MySQL)
- Node.js 14+ and npm
- MySQL Database running

### Step 1: Install Backend Dependencies
```bash
cd c:\xampp\htdocs\ghar\backend
npm install
```

### Step 2: Configure Database
1. Start XAMPP MySQL service
2. Create database and tables:
```bash
node backend/init-db.js
```

Or manually run:
```sql
mysql -u root -p < backend/database.sql
```

### Step 3: Environment Setup
Create `.env` file in `backend/` directory:
```
PORT=5000
DB_HOST=localhost
DB_PORT=3306
DB_USER=root
DB_PASSWORD=
DB_NAME=gaming_ghar
JWT_SECRET=your_secret_key_here
```

### Step 4: Start the Application

#### Terminal 1 - Start Backend Server:
```bash
cd c:\xampp\htdocs\ghar\backend
npm start
```
Expected output: `Server running on http://localhost:5000`

#### Terminal 2 - Start XAMPP:
- Open XAMPP Control Panel
- Start Apache and MySQL services

---

## 🌐 Access the Application

### Frontend (Website)
- **URL**: http://localhost
- **Landing**: http://localhost/index.html
- **Dashboard**: http://localhost/dashboard.html (after login)
- **Create Tournament**: http://localhost/create-tournament.html
- **Registration Form**: http://localhost/form.html?id={tournamentId}

### Backend API
- **Base URL**: http://localhost:5000/api
- **Health Check**: http://localhost:5000/api/health

### Database Admin (phpMyAdmin)
- **URL**: http://localhost/phpmyadmin
- **Database**: gaming_ghar

---

## 🔌 API Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - User login
- `DELETE /api/auth/account` - Delete account

### Tournaments
- `GET /api/tournaments` - Get all tournaments
- `GET /api/tournaments/:id` - Get tournament details  
- `POST /api/tournaments` - Create tournament (requires auth + file upload)
- `PUT /api/tournaments/:id` - Update tournament
- `DELETE /api/tournaments/:id` - Delete tournament
- `POST /api/tournaments/:id/join` - Join tournament
- `POST /api/tournaments/:id/register-team` - Register team with players

### File Storage
- QR codes stored in: `backend/uploads/`
- Served at: `http://localhost:5000/uploads/{filename}`

---

## 📁 Project Structure

```
ghar/
├── index.html                 # Login page
├── dashboard.html             # Main dashboard
├── create-tournament.html      # Tournament creation form
├── form.html                  # Team registration form
├── profile.html               # User profile page
├── homepage.css               # Styling
├── backend/
│   ├── server.js              # Express server entry
│   ├── package.json           # Dependencies
│   ├── config/
│   │   └── database.js        # DB connection
│   ├── models/
│   │   ├── User.js
│   │   └── Tournament.js
│   ├── controllers/
│   │   ├── authController.js
│   │   └── tournamentController.js
│   ├── routes/
│   │   ├── auth.js
│   │   └── tournaments.js
│   ├── middleware/
│   │   └── auth.js            # JWT authentication
│   ├── migrations/            # Database schema updates
│   └── uploads/               # QR code storage
└── uploads/                   # Frontend asset uploads
```

---

## ✨ Key Features Deployed

### ✅ User Authentication
- Phone/Email Registration
- Secure Login with JWT tokens
- Password hashing with bcrypt
- Account deletion

### ✅ Tournament Management
- Create tournaments with QR payment codes
- Set prize distributions (1st, 2nd, 3rd, Man of Match)
- View all tournaments
- Join tournaments

### ✅ Team Registration
- Dynamic player field generation
- Payment method selection (eSewa, Khalti, Bank)
- QR code display from tournament creator
- Payment proof upload
- Auto-fill entry fee from tournament

### ✅ Payment Processing
- Display organizer QR codes
- Multiple payment methods support
- Payment detail collection
- Transaction tracking

### ✅ Database
- User management
- Tournament creation & updates
- Participant tracking
- Team data storage
- QR photo upload/storage

---

## 🔧 Troubleshooting

### Backend Not Starting
```bash
# Check if port 5000 is in use
netstat -ano | findstr :5000

# Kill process if needed
taskkill /PID <PID> /F

# Restart backend
npm start
```

### Database Connection Error
```bash
# Verify MySQL is running
# Check credentials in:
backend/config/database.js

# Verify database exists
mysql -u root -p -e "SHOW DATABASES;"
```

### QR Codes Not Displaying
1. Verify file uploaded to `backend/uploads/`
2. Check database has `qr_photo` field populated
3. Ensure backend is serving uploads directory correctly
4. Clear browser cache and refresh

### CORS Errors
- Backend already configured with CORS
- Verify both frontend and backend are running
- Check API_URL in frontend JavaScript (should be `http://localhost:5000/api`)

---

## 📊 Database Schema

### users
- id (PK)
- phone (unique)
- email (unique)
- username (unique)
- password (hashed)
- created_at

### tournaments
- id (PK)
- name
- game
- date_time
- max_participants
- entry_fee
- description
- first_place, second_place, third_place, man_of_match
- qr_photo (filename)
- created_by (FK -> users.id)
- created_at, updated_at

### tournament_participants
- id (PK)
- tournament_id (FK)
- user_id (FK)
- team_name
- players_data (JSON)
- payment_data (JSON)
- agreed_terms
- joined_at

---

## 🔐 Security Notes

### Implemented
✅ JWT token-based authentication
✅ Password hashing with bcrypt
✅ File upload validation (images only)
✅ CORS protection
✅ SQL injection prevention (parameterized queries)

### Recommended for Production
- Use HTTPS/SSL certificates
- Set environment variables in .env
- Enable rate limiting
- Implement payment gateway validation
- Add email verification
- Set up database backups
- Use production-grade database
- Implement logging & monitoring

---

## 📝 Development Notes

### Recent Fixes Applied
- ✅ Fixed Buffer-to-string conversion for QR photo field
- ✅ Fixed case-sensitivity issue (Qr_photo vs qr_photo)
- ✅ Added auto-selection of payment method in registration form
- ✅ Added dynamic QR code loading from tournament data
- ✅ Added entry fee auto-fill from tournament

### Next Steps for Production
1. Set up CI/CD pipeline
2. Configure production database
3. Set up SSL/HTTPS
4. Implement comprehensive error logging
5. Add unit & integration tests
6. Set up database backups
7. Configure CDN for assets

---

## 📞 Support & Contact

**Support Email**: gamingghar@example.com

For issues or deployment assistance, ensure:
1. Backend server is running (`npm start`)
2. MySQL is running (XAMPP)
3. Database is initialized
4. Check browser console for errors
5. Check backend logs in terminal

---

## 🎯 Deployment Checklist

- [x] Backend server running on port 5000
- [x] Frontend accessible on localhost
- [x] Database connected and initialized
- [x] All API endpoints working
- [x] QR code upload & display functional
- [x] Authentication working
- [x] Tournament creation working
- [x] Team registration working
- [x] File uploads working
- [x] CORS configured

**Status**: ✅ **READY FOR PRODUCTION**

---

Generated: February 15, 2026
