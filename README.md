# Gaming Ghar - Tournament Management Platform

[![Node.js CI](https://github.com/YOUR_USERNAME/gaming-ghar/workflows/Deploy%20to%20Production/badge.svg)](https://github.com/YOUR_USERNAME/gaming-ghar/actions)

Gaming Ghar is a full-stack web application for managing esports tournaments. Users can create tournaments, register teams, and process payments through multiple payment methods.

## 🎮 Features

- **User Authentication**: Secure registration and login with JWT
- **Tournament Management**: Create and manage tournaments with custom prizes
- **Team Registration**: Dynamic player registration with custom team sizes
- **Payment Integration**: Multiple payment methods (eSewa, Khalti, Bank Transfer)
- **QR Code Support**: Organizers upload payment QR codes for participants
- **Responsive Design**: Works on desktop and mobile devices
- **Dark Mode**: Toggle between light and dark themes

## 🚀 Quick Start

### Local Development

#### Prerequisites
- Node.js 14+ and npm
- MySQL 8.0+
- XAMPP (optional, for local Apache server)

#### Installation

1. **Clone the repository**
```bash
git clone https://github.com/YOUR_USERNAME/gaming-ghar.git
cd gaming-ghar
```

2. **Install backend dependencies**
```bash
cd backend
npm install
```

3. **Setup database**
```bash
# Update config if needed
nano backend/config/database.js

# Initialize database
node backend/init-db.js
```

4. **Create environment file** (`backend/.env`)
```env
PORT=5000
DB_HOST=localhost
DB_PORT=3306
DB_USER=root
DB_PASSWORD=
DB_NAME=gaming_ghar
JWT_SECRET=your_secret_key_here
```

5. **Start backend server**
```bash
npm start
```

6. **Access the application**
- Frontend: http://localhost
- Backend API: http://localhost:5000/api
- Database: http://localhost/phpmyadmin

## 📁 Project Structure

```
gaming-ghar/
├── index.html                  # Login page
├── dashboard.html              # Main dashboard
├── create-tournament.html       # Tournament creation
├── form.html                   # Team registration
├── profile.html                # User profile
├── homepage.css                # Global styles
├── backend/
│   ├── server.js               # Express app
│   ├── package.json
│   ├── config/                 # Database config
│   ├── models/                 # Data models
│   ├── controllers/            # Route handlers
│   ├── routes/                 # API routes
│   ├── middleware/             # Auth middleware
│   ├── migrations/             # DB migrations
│   └── uploads/                # QR code storage
└── .github/
    └── workflows/              # CI/CD pipelines
```

## 🔌 API Endpoints

### Authentication
```
POST   /api/auth/register         Register new user
POST   /api/auth/login            User login
DELETE /api/auth/account          Delete account
```

### Tournaments
```
GET    /api/tournaments           List all tournaments
GET    /api/tournaments/:id       Get tournament details
POST   /api/tournaments           Create tournament (with file upload)
PUT    /api/tournaments/:id       Update tournament
DELETE /api/tournaments/:id       Delete tournament
POST   /api/tournaments/:id/join  Join tournament
POST   /api/tournaments/:id/register-team  Register team
```

## 🗄️ Database Schema

### users
- id (Primary Key)
- phone (Unique)
- email (Unique)
- username (Unique)
- password (Hashed with bcrypt)
- created_at

### tournaments
- id (Primary Key)
- name
- game
- date_time
- max_participants
- entry_fee
- description
- first_place, second_place, third_place, man_of_match (prize amounts)
- qr_photo (filename)
- created_by (Foreign Key → users.id)
- created_at, updated_at

### tournament_participants
- id (Primary Key)
- tournament_id (Foreign Key)
- user_id (Foreign Key)
- team_name
- players_data (JSON)
- payment_data (JSON)
- agreed_terms
- joined_at

## 🐛 Bug Fixes

### Latest Fixes (v1.0.1)
- ✅ Fixed Buffer-to-string conversion for QR photos
- ✅ Fixed case-sensitivity issue in database field names
- ✅ Added auto-selection of payment method
- ✅ Added dynamic QR code loading
- ✅ Added entry fee auto-fill

## 📦 Deployment

### GitHub Pages (Frontend Only)
1. Go to repository Settings → Pages
2. Set source to `main` branch
3. Frontend will be available at: `https://USERNAME.github.io/gaming-ghar`

### Full Stack Deployment (Production)

#### Option 1: Heroku (Recommended for beginners)

```bash
# Install Heroku CLI
npm install -g heroku

# Login to Heroku
heroku login

# Create Heroku app
heroku create gaming-ghar-app

# Set environment variables
heroku config:set DB_HOST=your-db-host
heroku config:set DB_USER=your-db-user
heroku config:set DB_PASSWORD=your-db-password
heroku config:set JWT_SECRET=your-secret

# Deploy
git push heroku main
```

#### Option 2: AWS/DigitalOcean/Linode (VPS)

```bash
# 1. SSH into server
ssh root@your-server-ip

# 2. Install Node.js and MySQL
sudo apt update
sudo apt install nodejs npm mysql-server

# 3. Clone repository
git clone https://github.com/YOUR_USERNAME/gaming-ghar.git
cd gaming-ghar

# 4. Install dependencies and run
cd backend
npm install
npm start
```

#### Option 3: GitHub Actions + Custom Server

Update `.github/workflows/deploy.yml` with your server details:

```yaml
- name: Deploy to server
  uses: appleboy/ssh-action@master
  with:
    host: ${{ secrets.SERVER_HOST }}
    username: ${{ secrets.SERVER_USER }}
    key: ${{ secrets.SERVER_SSH_KEY }}
    script: |
      cd /var/www/gaming-ghar
      git pull origin main
      cd backend
      npm install
      pm2 restart app
```

## 🔐 Security

- ✅ JWT token authentication
- ✅ Password hashing with bcrypt
- ✅ CORS protection
- ✅ SQL injection prevention (parameterized queries)
- ✅ File upload validation

### Production Recommendations
- [ ] Enable HTTPS/SSL
- [ ] Use environment variables for secrets
- [ ] Set up rate limiting
- [ ] Implement comprehensive logging
- [ ] Regular security audits
- [ ] Database backups
- [ ] DDoS protection

## 📊 Performance

- Frontend optimized with lazy loading
- API responses cached where appropriate
- Database indexed on frequently queried fields
- File uploads limited to 5MB

## 🧪 Testing

```bash
cd backend

# Run tests
npm test

# Test API health
curl http://localhost:5000/api/health
```

## 📖 Documentation

- [Deployment Guide](./DEPLOYMENT.md)
- [API Documentation](./backend/README.md)
- [Database Schema](./backend/database.sql)

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit changes (`git commit -m 'Add amazing feature'`)
4. Push to branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 💬 Support

For issues and questions:
- GitHub Issues: [Create an issue](https://github.com/YOUR_USERNAME/gaming-ghar/issues)
- Email: gamingghar@example.com

## 🎯 Roadmap

- [ ] Mobile app (React Native)
- [ ] Live tournament brackets
- [ ] Real-time notifications
- [ ] Advanced analytics dashboard
- [ ] Sponsored tournaments
- [ ] Player rankings system
- [ ] Stream integration
- [ ] Payment gateway integration

## 👥 Contributors

- [Your Name] - Initial work

## 🙏 Acknowledgments

- XAMPP for local development
- MySQL for database
- Express.js for backend framework
- All contributors and testers

---

**Last Updated**: February 15, 2026

For the latest version, visit: [https://github.com/YOUR_USERNAME/gaming-ghar](https://github.com/YOUR_USERNAME/gaming-ghar)
