# ? QUICK DEPLOYMENT CHECKLIST

## ?? STEP-BY-STEP DEPLOYMENT

### ? PHASE 1: RAILWAY DATABASE (5 minutes)
1. [ ] Go to https://railway.app
2. [ ] Sign in with GitHub
3. [ ] Click "New Project"
4. [ ] Select "Provision MySQL"
5. [ ] Wait for MySQL to be ready
6. [ ] Click MySQL service ? "Variables" tab
7. [ ] Copy these credentials:
   - [ ] MYSQL_HOST
   - [ ] MYSQL_PORT
   - [ ] MYSQL_DATABASE
   - [ ] MYSQL_USER
   - [ ] MYSQL_PASSWORD

---

### ? PHASE 2: RENDER WEB SERVICE (10 minutes)
1. [ ] Go to https://render.com
2. [ ] Sign in with GitHub
3. [ ] Click "New +" ? "Web Service"
4. [ ] Select repository: **Just-specs/It12_NVG_PRIME**
5. [ ] Configure:
   - [ ] Name: **nvg-prime-dispatch**
   - [ ] Region: **Oregon (US West)** or closest
   - [ ] Branch: **main**
   - [ ] Runtime: **Docker**
6. [ ] Click "Advanced" ? Add Environment Variables:

**Copy-Paste These Variables:**
\\\
APP_NAME=NVG Prime Dispatch
APP_ENV=production
APP_DEBUG=false
LOG_LEVEL=error
SESSION_DRIVER=database
SESSION_SECURE_COOKIE=true
CACHE_STORE=database
QUEUE_CONNECTION=database
\\\

**Database Variables (Use Railway credentials):**
\\\
DB_CONNECTION=mysql
DB_HOST=<PASTE_RAILWAY_HOST>
DB_PORT=3306
DB_DATABASE=<PASTE_RAILWAY_DATABASE>
DB_USERNAME=<PASTE_RAILWAY_USER>
DB_PASSWORD=<PASTE_RAILWAY_PASSWORD>
\\\

7. [ ] Generate NEW APP_KEY locally:
   \\\ash
   php artisan key:generate --show
   \\\
   Copy the output and add as environment variable:
   \\\
   APP_KEY=base64:xxxxxxxxxxxx
   \\\

8. [ ] Add APP_URL (you'll get this after first deploy):
   \\\
   APP_URL=https://nvg-prime-dispatch.onrender.com
   \\\

9. [ ] Click "Create Web Service"

---

### ? PHASE 3: PUSH YOUR CODE (2 minutes)
\\\ash
cd "C:\IT12_project\justin backup project\IT12-backup-2026-01-05_194918"

# Add all files
git add .

# Commit
git commit -m "feat: production deployment ready with co-driver system"

# Push to trigger deployment
git push origin main
\\\

---

### ? PHASE 4: MONITOR DEPLOYMENT (5-10 minutes)
1. [ ] Watch Render deployment logs
2. [ ] Look for success messages:
   - [ ] "composer install" completed
   - [ ] "npm run build" completed
   - [ ] "Migration table created successfully"
   - [ ] "Migrated: xxxx_create_users_table"
   - [ ] "Server started on port 10000"

---

### ? PHASE 5: TEST YOUR APP (5 minutes)
1. [ ] Open your Render URL
2. [ ] Test login page loads
3. [ ] Log in with credentials
4. [ ] Check dashboard
5. [ ] Test key features:
   - [ ] View drivers
   - [ ] View delivery requests
   - [ ] View co-drivers
   - [ ] Create new record (to test database write)

---

## ?? IF SOMETHING GOES WRONG

### ? Build Failed
1. Check Render logs for error
2. Common issues:
   - Missing environment variable
   - Syntax error in nixpacks.toml
   - Composer dependency issue

### ? Database Connection Error
1. Verify Railway MySQL is running
2. Double-check all DB_ variables in Render
3. Test connection from Railway dashboard

### ? 500 Error After Deployment
1. Go to Render Dashboard ? Shell
2. Run:
   \\\ash
   php artisan config:clear
   php artisan cache:clear
   php artisan migrate --force
   \\\

### ? CSRF Token Mismatch
1. Verify SESSION_DRIVER=database
2. Verify SESSION_SECURE_COOKIE=true
3. Verify APP_URL matches your Render domain
4. Clear browser cookies

---

## ?? TOTAL TIME: ~25-30 minutes

---

## ?? DONE? CHECK THESE:
- [ ] App loads at Render URL
- [ ] Can log in successfully
- [ ] No errors in console
- [ ] Database operations work
- [ ] All pages accessible
- [ ] Co-driver features work

---

## ?? WHAT'S DEPLOYED:
? Co-Driver management system
? Deletion approval system
? Driver management
? Delivery request system
? Trip tracking
? Vehicle management
? Client management
? Reports (daily, weekly, monthly)
? Audit logs
? Notifications

---

## ?? AFTER DEPLOYMENT:
1. Save your Render URL
2. Share with team
3. Test all features thoroughly
4. Set up custom domain (optional)
5. Enable auto-deploy on push
6. Set up Railway backups

---

**Created:** January 05, 2026
**By:** Rovo Dev
