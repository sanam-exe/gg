# GitHub Deployment Guide for Gaming Ghar

## 📋 Table of Contents
1. [Create GitHub Repository](#create-repository)
2. [Push Code to GitHub](#push-to-github)
3. [Deployment Options](#deployment-options)
4. [GitHub Actions Setup](#github-actions)
5. [Production URL Setup](#production-urls)

---

## Create Repository

### Step 1: Create on GitHub.com

1. Go to [GitHub.com](https://github.com/new)
2. Create new repository with these settings:
   - **Repository name**: `gaming-ghar`
   - **Description**: `Tournament management platform for esports`
   - **Visibility**: Public (for GitHub Pages) or Private (for private deployment)
   - **Initialize with**: None (we'll push existing code)

3. Click **Create repository**

---

## Push to GitHub

### Step 1: Configure Git (First time only)

```bash
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

### Step 2: Add Remote Repository

```bash
cd c:\xampp\htdocs\ghar

# Add the remote origin
git remote add origin https://github.com/YOUR_USERNAME/gaming-ghar.git
```

Replace `YOUR_USERNAME` with your actual GitHub username.

### Step 3: Prepare Files for Commit

```bash
# Check status
git status

# Add all files
git add .

# Commit changes
git commit -m "Initial commit: Gaming Ghar tournament management platform"
```

### Step 4: Push to GitHub

```bash
# Push to master/main branch
git branch -M main
git push -u origin main
```

### Step 5: Verify on GitHub

Visit: `https://github.com/YOUR_USERNAME/gaming-ghar`

You should see all your files uploaded!

---

## Deployment Options

### Option A: Frontend Only (GitHub Pages)

Perfect for showing the website interface.

#### Setup:

1. **Go to repository Settings**
   - Click Settings tab
   - Scroll to "Pages" section
   - Source: Select `main` branch
   - /root directory
   - Click Save

2. **Access your site**
   - URL: `https://YOUR_USERNAME.github.io/gaming-ghar`
   - Available in 2-5 minutes

#### Limitations:
- Frontend only (no backend API)
- Cannot access real database
- Payment features won't work
- For demo purposes only

---

### Option B: Full Stack (Recommended)

Deploy both frontend and backend for full functionality.

#### Best Services:
1. **Heroku** (Easiest for beginners)
2. **DigitalOcean** (Most affordable)
3. **AWS** (Most scalable)
4. **Railway** (Modern alternative)

---

## GitHub Actions Setup

### Automated CI/CD Pipeline

The workflow file is already created at `.github/workflows/deploy.yml`

#### What it does:
- ✅ Runs on every push to main branch
- ✅ Installs dependencies
- ✅ Runs database migrations
- ✅ Tests API health
- ✅ Can deploy to production server

### View Workflow Status

1. Go to **Actions** tab in GitHub
2. See build status and logs
3. Check for any errors

---

## Production Deployment - Step by Step

### Method 1: Deploy to Heroku (Easiest)

#### Step 1: Create Heroku Account
- Visit [heroku.com](https://www.heroku.com)
- Sign up for free account

#### Step 2: Install Heroku CLI

```bash
# Download and install from https://devcenter.heroku.com/articles/heroku-cli

# Verify installation
heroku --version
```

#### Step 3: Create Heroku App

```bash
# Login
heroku login

# Create app
heroku create gaming-ghar-yourusername

# View app
heroku open
```

#### Step 4: Add MySQL Database

```bash
# Add ClearDB MySQL (free plan)
heroku addons:create cleardb:ignite

# Get connection string
heroku config | grep CLEARDB_DATABASE_URL
```

#### Step 5: Configure Environment

```bash
# Set environment variables
heroku config:set JWT_SECRET=your_very_secret_key
heroku config:set NODE_ENV=production
```

#### Step 6: Deploy from GitHub

```bash
# Option 1: Connect GitHub directly
heroku login
heroku create gaming-ghar-yourusername
heroku git:remote -a gaming-ghar-yourusername

# Option 2: Push via Git
git push heroku main
```

#### Step 7: View Logs

```bash
heroku logs --tail
heroku open
```

**Your app is now live!** 🎉

---

### Method 2: Deploy to DigitalOcean (Most Popular)

#### Step 1: Create DigitalOcean Account
- Visit [digitalocean.com](https://www.digitalocean.com)
- Create account (includes $200 credit)

#### Step 2: Create Droplet

1. Click "Create" → "Droplets"
2. Choose:
   - OS: Ubuntu 20.04 LTS
   - Size: $5/month (1GB RAM)
   - Region: Closest to you
   - Authentication: SSH Key

#### Step 3: Initial Setup

```bash
# SSH into droplet
ssh root@YOUR_DROPLET_IP

# Update system
apt update && apt upgrade -y

# Install Node.js
curl -fsSL https://deb.nodesource.com/setup_16.x | sudo -E bash -
apt install -y nodejs git

# Install MySQL
apt install -y mysql-server

# Start MySQL
systemctl start mysql-server
```

#### Step 4: Deploy Application

```bash
# Clone from GitHub
cd /var/www
git clone https://github.com/YOUR_USERNAME/gaming-ghar.git
cd gaming-ghar

# Setup backend
cd backend
npm install

# Create .env file
nano .env
# Add: PORT=5000, DB settings, JWT_SECRET

# Start backend
npm start &
```

#### Step 5: Setup Frontend

```bash
# Using Nginx as reverse proxy
apt install -y nginx

# Create nginx config
nano /etc/nginx/sites-available/default
```

Add this configuration:
```nginx
server {
    listen 80;
    server_name YOUR_DOMAIN_OR_IP;

    # Frontend
    location / {
        root /var/www/gaming-ghar;
        try_files $uri $uri/ /index.html;
    }

    # Backend API
    location /api/ {
        proxy_pass http://localhost:5000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_cache_bypass $http_upgrade;
    }
}
```

#### Step 6: Restart Nginx

```bash
systemctl restart nginx
```

**Access your app**: `http://YOUR_DROPLET_IP`

---

### Method 3: AWS Deployment

See [AWS Deployment Guide](./AWS_DEPLOYMENT.md)

---

## Production URLs

Once deployed, you'll have URLs like:

### GitHub Pages (Frontend Demo)
```
https://YOUR_USERNAME.github.io/gaming-ghar
```

### Custom Domain

1. **Register domain** - GoDaddy, Namecheap, etc.
2. **Update DNS** - Point to your hosting provider
3. **Add SSL** - Let's Encrypt (free)
4. **Access**: `https://yourdomain.com`

---

## GitHub Secrets for CI/CD

Add these secrets to GitHub for automated deployment:

1. Go to Settings → Secrets → New Repository Secret

Add these secrets:
```
SERVER_HOST={your-server-ip}
SERVER_USER={username}
SERVER_SSH_KEY={ssh-private-key}
DB_PASSWORD={database-password}
JWT_SECRET={jwt-secret-key}
```

Then use in workflows:
```yaml
- run: echo ${{ secrets.JWT_SECRET }}
```

---

## Continuous Integration Checklist

- [x] Git repository created
- [x] Code pushed to GitHub
- [x] .gitignore configured
- [x] GitHub Actions workflow ready
- [x] Deployment method chosen
- [ ] Production account created
- [ ] Backend deployed
- [ ] Database configured
- [ ] Frontend deployed
- [ ] Domain configured
- [ ] SSL certificate installed
- [ ] Monitoring enabled

---

## Commands Reference

```bash
# Git commands
git status                    # Check changes
git add .                     # Stage all changes
git commit -m "message"       # Create commit
git push origin main          # Push to GitHub
git pull origin main          # Pull latest changes
git log                       # View commit history

# GitHub Pages setup
git branch -M main            # Rename to main
git push -u origin main       # Push to GitHub

# Heroku commands
heroku login                  # Login to Heroku
heroku create app-name        # Create app
git push heroku main          # Deploy
heroku logs --tail            # View logs

# Server management
ssh user@server-ip            # SSH into server
git clone URL                 # Clone repository
npm install                   # Install dependencies
npm start                     # Start server
```

---

## Troubleshooting

### 1. Push Rejected
```bash
# Pull latest first
git pull origin main
git push origin main
```

### 2. branch.master does not point to a commit
```bash
# Rename branch to main
git branch -M main
git push -u origin main
```

### 3. Permission Denied (Public Key)
```bash
# Generate SSH key
ssh-keygen -t ed25519

# Add to GitHub:
# Settings → SSH and GPG keys → New SSH key
# Paste public key
```

### 4. Heroku Deploy Fails
```bash
# Check logs
heroku logs --tail

# Check config
heroku config
```

---

## Next Steps

1. ✅ Push code to GitHub
2. ✅ Choose deployment platform
3. ✅ Deploy application
4. ✅ Configure domain
5. ✅ Set up monitoring
6. ✅ Configure backups
7. ✅ Enable SSL
8. ✅ Share live URL

---

## Useful Resources

- [GitHub Docs](https://docs.github.com)
- [Heroku Documentation](https://devcenter.heroku.com)
- [DigitalOcean Tutorials](https://www.digitalocean.com/community/tutorials)
- [AWS Tutorials](https://aws.amazon.com/getting-started)
- [Node.js Deployment Guide](https://nodejs.org/en/docs/guides/nodejs-docker-webapp)

---

## Support

For issues:
1. Check GitHub Issues
2. Check deployment platform docs
3. Review console logs
4. Contact support team

---

**Last Updated**: February 15, 2026
