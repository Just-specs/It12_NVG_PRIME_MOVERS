# ?? DEPLOYMENT GUIDE - Render (Web) + Railway (Database)

## Project: NVG Prime Movers Dispatch System
**Date:** January 05, 2026
**Repository:** https://github.com/Just-specs/It12_NVG_PRIME.git

---

## ?? PRE-DEPLOYMENT CHECKLIST

### ? What You Have Ready
- ? Laravel 12 application
- ? Git repository connected to GitHub
- ? Procfile configured
- ? nixpacks.toml configured
- ? Co-Driver system implemented
- ? Deletion approval system
- ? All migrations included

---

## ??? STEP 1: SETUP RAILWAY DATABASE (MySQL)

### 1.1 Create Railway Project
1. Go to [railway.app](https://railway.app)
2. Sign in with GitHub
3. Click **"New Project"**
4. Select **"Provision MySQL"**

### 1.2 Get Database Credentials
After MySQL is created, click on it and go to **Variables** tab. You'll see:
- `MYSQL_HOST` (e.g., containers-us-west-xxx.railway.app)
- `MYSQL_PORT` (usually 3306)
- `MYSQL_DATABASE`
- `MYSQL_USER` (usually root)
- `MYSQL_PASSWORD`
- `MYSQL_URL` (connection string)

### 1.3 Save These Credentials
Copy all these values - you'll need them for Render!

---

## ?? STEP 2: DEPLOY TO RENDER (Web Service)

### 2.1 Connect GitHub Repository
1. Go to [render.com](https://render.com)
2. Sign in with GitHub
3. Click **"New +"** ? **"Web Service"**
4. Connect your repository: `https://github.com/Just-specs/It12_NVG_PRIME.git`
5. Click **"Connect"**

### 2.2 Configure Web Service
Fill in these settings:

**Basic Settings:**
- **Name:** `nvg-prime-dispatch` (or your preferred name)
- **Region:** Choose closest to you (e.g., Oregon, Singapore)
- **Branch:** `main`
- **Root Directory:** (leave empty)
- **Runtime:** `Docker`

**Build & Deploy:**
Render will automatically detect your `nixpacks.toml` file!

### 2.3 Configure Environment Variables
Click **"Advanced"** ? **"Add Environment Variable"**

Add these variables (use your Railway credentials):

\\\
APP_NAME="NVG Prime Dispatch"
APP_ENV=production
APP_KEY=base64:IR7ncca5zsOFQi+LPhYBIG8Ay9VgQgN9Y5UgAuGGvFg=
APP_DEBUG=false
APP_URL=https://your-app-name.onrender.com

LOG_CHANNEL=stack
LOG_LEVEL=error

# DATABASE - Use Railway credentials here
DB_CONNECTION=mysql
DB_HOST=[YOUR_RAILWAY_MYSQL_HOST]
DB_PORT=3306
DB_DATABASE=[YOUR_RAILWAY_DATABASE]
DB_USERNAME=[YOUR_RAILWAY_USER]
DB_PASSWORD=[YOUR_RAILWAY_PASSWORD]

# Session
SESSION_DRIVER=database
SESSION_LIFETIME=120
SESSION_ENCRYPT=false
SESSION_PATH=/
SESSION_DOMAIN=null
SESSION_SECURE_COOKIE=true

# Cache
CACHE_STORE=database
CACHE_PREFIX=nvg_cache

# Queue
QUEUE_CONNECTION=database

# Mail (configure if needed)
MAIL_MAILER=log
MAIL_FROM_ADDRESS=noreply@nvgprime.com
MAIL_FROM_NAME="NVG Prime Dispatch"
\\\

**?? IMPORTANT:** Replace the placeholders with your actual Railway database credentials!

### 2.4 Generate New APP_KEY (Security Best Practice)
For production, generate a new APP_KEY:
1. On your local machine, run: `php artisan key:generate --show`
2. Copy the generated key (it starts with `base64:`)
3. Update the `APP_KEY` environment variable in Render

---

## ?? STEP 3: PREPARE YOUR CODE FOR DEPLOYMENT

### 3.1 Commit Recent Changes
\\\ash
cd "C:\IT12_project\justin backup project\IT12-backup-2026-01-05_194918"

# Stage all changes
git add .

# Commit
git commit -m "feat: Ready for production deployment with co-driver system"

# Push to GitHub
git push origin main
\\\

### 3.2 Verify nixpacks.toml
Your file looks good! It includes:
- ? PHP 8.2 with required extensions
- ? Composer install
- ? NPM build
- ? Migrations on start
- ? Proper server command

---

## ?? STEP 4: DEPLOY!

### 4.1 Trigger Render Deployment
1. After pushing to GitHub, Render will automatically start building
2. Watch the deployment logs in Render dashboard
3. Build process takes 5-10 minutes (first time)

### 4.2 Monitor Build Logs
Look for these success indicators:
- ? `composer install` completed
- ? `npm run build` completed
- ? Migrations ran successfully
- ? Server started on port 

---

## ? STEP 5: POST-DEPLOYMENT VERIFICATION

### 5.1 Test Your Application
1. Open your Render URL: `https://your-app-name.onrender.com`
2. Try logging in with existing credentials
3. Test key features:
   - Dashboard loads
   - Can view drivers
   - Can view delivery requests
   - Co-drivers system works
   - Deletion approval works

### 5.2 If Login Fails
Run these commands in Render Shell (Dashboard ? Shell):
\\\ash
php artisan config:clear
php artisan cache:clear
php artisan route:clear
php artisan view:clear
\\\

---

## ?? TROUBLESHOOTING

### Issue: "500 Internal Server Error"
**Solution:**
1. Check Render logs for errors
2. Verify all environment variables are set
3. Ensure APP_KEY is set correctly
4. Check database connection (Railway credentials correct?)

### Issue: "Connection Refused" to Database
**Solution:**
1. Verify Railway MySQL is running
2. Check DB_HOST, DB_PORT, DB_DATABASE, DB_USERNAME, DB_PASSWORD
3. Ensure Railway allows external connections (it should by default)

### Issue: "CSRF Token Mismatch"
**Solution:**
1. Set `SESSION_DRIVER=database`
2. Set `SESSION_SECURE_COOKIE=true`
3. Ensure APP_URL matches your Render domain
4. Clear cache: `php artisan cache:clear`

### Issue: Assets Not Loading (CSS/JS)
**Solution:**
1. Check if `npm run build` ran successfully in logs
2. Verify `public` directory exists
3. Run: `php artisan storage:link`

### Issue: Migrations Not Running
**Solution:**
Check nixpacks.toml start command includes:
\\\
php artisan migrate --force
\\\

---

## ?? QUICK REFERENCE

### Railway Dashboard
- View database metrics
- Check connection count
- Monitor database size
- Access database directly via CLI or GUI tools

### Render Dashboard
- View deployment logs
- Monitor application performance
- Access shell for debugging
- Set up custom domains
- Configure auto-deploy on push

### Useful Render Shell Commands
\\\ash
# Check Laravel version
php artisan --version

# View environment
php artisan env

# Clear all caches
php artisan optimize:clear

# Run migrations
php artisan migrate --force

# Create admin user (if needed)
php artisan tinker
>>> User::create(['name'=>'Admin', 'email'=>'admin@nvg.com', 'password'=>bcrypt('password'), 'role'=>'admin'])
\\\

---

## ?? ESTIMATED COSTS

### Railway MySQL
- **Free Tier:** \ credit monthly (sufficient for small projects)
- **Pro:** Pay as you go after credits

### Render Web Service
- **Free Tier:** Available (spins down after inactivity)
- **Starter:** \/month (always running)
- **Standard:** \/month (more resources)

**Recommended:** Start with free tiers, upgrade as needed.

---

## ?? SUCCESS CHECKLIST

After successful deployment:
- ? Application loads at Render URL
- ? Can log in successfully
- ? Database connected (Railway)
- ? All pages load without errors
- ? Co-driver system functional
- ? Deletion approval system works
- ? Can create/edit/delete records
- ? Notifications work
- ? Reports generate correctly

---

## ?? NEXT STEPS

1. **Custom Domain:** Configure in Render dashboard
2. **SSL:** Automatic with Render (free)
3. **Backups:** Set up Railway automatic backups
4. **Monitoring:** Use Render's built-in monitoring
5. **Email:** Configure SMTP for email notifications
6. **OAuth:** Set up Google OAuth if needed

---

## ?? NEED HELP?

- **Railway Docs:** https://docs.railway.app
- **Render Docs:** https://render.com/docs
- **Laravel Deployment:** https://laravel.com/docs/deployment

---

**Created by:** Rovo Dev
**Date:** January 05, 2026
**Project:** IT12 NVG Prime Movers Dispatch System
