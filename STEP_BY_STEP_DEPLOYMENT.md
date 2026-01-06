# ?? STEP-BY-STEP DEPLOYMENT GUIDE
## Deploy NVG Prime Dispatch to Render + Railway

**Total Time:** 25-30 minutes  
**Difficulty:** Easy - Just follow along!  
**Your Generated APP_KEY:** `base64:AYetVDVIb9XAvxM8GrW3TeYhbWN3CZXPtE/6qPZ0v4k=`

---

# PART 1: SETUP RAILWAY DATABASE (10 minutes)

## Step 1: Create Railway Account & Login

1. Open your web browser
2. Go to: **https://railway.app**
3. Click **"Login"** button (top right)
4. Choose **"Login with GitHub"**
5. Authorize Railway to access your GitHub account
6. You'll see the Railway dashboard

---

## Step 2: Create New Railway Project

1. On Railway dashboard, click the **"New Project"** button
   - It's a big purple button in the center or top right
2. A menu will appear with options

---

## Step 3: Provision MySQL Database

1. From the menu, click **"Provision MySQL"**
2. Railway will start creating your MySQL database
3. Wait 10-30 seconds - you'll see a purple box appear
4. The box will say **"MySQL"** with a database icon
5. Click on the **MySQL box** to open it

---

## Step 4: Get Your Database Credentials

This is VERY IMPORTANT - you need these for Render!

1. Inside the MySQL service, click the **"Variables"** tab
2. You'll see a list of environment variables
3. **Copy and save these values** (I recommend opening Notepad):

### ?? Copy These Values:

**MYSQL_HOST:**
\\\
Example: containers-us-west-123.railway.app
\\\
?? Copy yours: ___________________________

**MYSQL_PORT:**
\\\
Usually: 3306
\\\
?? Copy yours: ___________________________

**MYSQL_DATABASE:**
\\\
Example: railway
\\\
?? Copy yours: ___________________________

**MYSQL_USER:**
\\\
Usually: root
\\\
?? Copy yours: ___________________________

**MYSQL_PASSWORD:**
\\\
Example: zxK9pL2qW4rT6vN8hB3mD7
\\\
?? Copy yours: ___________________________

**MYSQL_URL (Optional - for reference):**
\\\
Example: mysql://root:password@host:3306/database
\\\

---

## Step 5: Test Your Database (Optional but Recommended)

1. In Railway, stay on the **Variables** tab
2. Look for **"MYSQL_URL"** - this is your connection string
3. You can test connection using any MySQL client (MySQL Workbench, DBeaver, etc.)
4. Or just trust that Railway set it up correctly ?

---

## ? Railway Setup Complete!

You now have:
- ? MySQL database running on Railway
- ? Database credentials saved

**Keep your Notepad with credentials open - you'll need them next!**

---

# PART 2: SETUP RENDER WEB SERVICE (15 minutes)

## Step 6: Create Render Account & Login

1. Open a new browser tab
2. Go to: **https://render.com**
3. Click **"Get Started"** or **"Sign Up"** button
4. Choose **"Sign up with GitHub"**
5. Authorize Render to access your GitHub
6. You'll see the Render dashboard

---

## Step 7: Create New Web Service

1. On Render dashboard, click **"New +"** button (top right)
2. From dropdown menu, select **"Web Service"**
3. You'll see a page to connect your repository

---

## Step 8: Connect Your GitHub Repository

### Option A: Repository Already Listed
1. Look for **"It12_NVG_PRIME"** in the list
2. Click the **"Connect"** button next to it

### Option B: Repository Not Listed
1. Click **"Configure account"** link
2. In GitHub, give Render access to your repositories
3. Select **"Just-specs/It12_NVG_PRIME"**
4. Save and return to Render
5. Now click **"Connect"** next to your repository

---

## Step 9: Configure Basic Settings

You'll see a form with many fields. Fill them in:

### Name:
\\\
nvg-prime-dispatch
\\\
(or choose your own name - this will be part of your URL)

### Region:
\\\
Oregon (US West)
\\\
(or choose closest to your location)

### Branch:
\\\
main
\\\

### Root Directory:
\\\
(leave empty)
\\\

### Runtime:
\\\
Docker
\\\
**IMPORTANT:** Render should auto-detect this because you have nixpacks.toml

### Build Command:
\\\
(leave empty - nixpacks handles this)
\\\

### Start Command:
\\\
(leave empty - nixpacks handles this)
\\\

---

## Step 10: Choose Your Plan

Scroll down to **Instance Type**:

### For Testing (Free):
- Select **"Free"**
- ?? Note: App sleeps after 15 minutes of inactivity
- Good for testing, not for production

### For Production (Recommended):
- Select **"Starter"** - \/month
- Always running, no sleep
- 512 MB RAM, 0.5 CPU

Choose what fits your needs, you can upgrade later!

---

## Step 11: Add Environment Variables (CRITICAL STEP!)

This is the most important part! Scroll down to **"Environment Variables"**

Click **"Add Environment Variable"** for each of these:

### ?? COPY-PASTE THESE EXACTLY:

#### 1. Application Settings

**Key:** `APP_NAME`  
**Value:** `NVG Prime Dispatch`

**Key:** `APP_ENV`  
**Value:** `production`

**Key:** `APP_KEY`  
**Value:** `base64:AYetVDVIb9XAvxM8GrW3TeYhbWN3CZXPtE/6qPZ0v4k=`

**Key:** `APP_DEBUG`  
**Value:** `false`

**Key:** `LOG_LEVEL`  
**Value:** `error`

---

#### 2. Database Settings (USE YOUR RAILWAY CREDENTIALS!)

**Key:** `DB_CONNECTION`  
**Value:** `mysql`

**Key:** `DB_HOST`  
**Value:** `[PASTE YOUR MYSQL_HOST FROM RAILWAY]`  
Example: containers-us-west-123.railway.app

**Key:** `DB_PORT`  
**Value:** `3306`

**Key:** `DB_DATABASE`  
**Value:** `[PASTE YOUR MYSQL_DATABASE FROM RAILWAY]`  
Example: railway

**Key:** `DB_USERNAME`  
**Value:** `[PASTE YOUR MYSQL_USER FROM RAILWAY]`  
Example: root

**Key:** `DB_PASSWORD`  
**Value:** `[PASTE YOUR MYSQL_PASSWORD FROM RAILWAY]`  
Example: zxK9pL2qW4rT6vN8hB3mD7

---

#### 3. Session & Cache Settings

**Key:** `SESSION_DRIVER`  
**Value:** `database`

**Key:** `SESSION_LIFETIME`  
**Value:** `120`

**Key:** `SESSION_SECURE_COOKIE`  
**Value:** `true`

**Key:** `CACHE_STORE`  
**Value:** `database`

**Key:** `QUEUE_CONNECTION`  
**Value:** `database`

---

#### 4. Mail Settings (Basic - for now)

**Key:** `MAIL_MAILER`  
**Value:** `log`

**Key:** `MAIL_FROM_ADDRESS`  
**Value:** `noreply@nvgprime.com`

**Key:** `MAIL_FROM_NAME`  
**Value:** `NVG Prime Dispatch`

---

## Step 12: Review and Create

1. Double-check all environment variables are entered correctly
2. **ESPECIALLY** verify your database credentials from Railway
3. Scroll to the bottom
4. Click **"Create Web Service"** button

---

## Step 13: Watch the Build Process

1. Render will start building your application
2. You'll see a log screen with lots of text scrolling
3. This takes **5-10 minutes** (first time)

### What to Look For (Success Indicators):

? `Cloning repository...`  
? `Installing PHP dependencies`  
? `composer install` success  
? `npm install` success  
? `npm run build` success  
? `Running migrations...`  
? `Migration table created successfully`  
? `Migrated: 2014_10_12_000000_create_users_table`  
? `Migrated: 2014_10_12_100000_create_password_reset_tokens_table`  
? ... (all 33 migrations)  
? `Server listening on port 10000`

### If You See Errors:
- **"Connection refused"** ? Check database credentials
- **"SQLSTATE[HY000]"** ? Database connection issue
- **"composer install failed"** ? Usually temporary, Render will retry

---

## Step 14: Get Your Application URL

1. Once build succeeds, you'll see **"Live"** with a green dot
2. At the top of the page, you'll see your URL:
   \\\
   https://nvg-prime-dispatch.onrender.com
   \\\
3. **COPY THIS URL!**

---

## Step 15: Add APP_URL Environment Variable

**IMPORTANT:** We need to add one more environment variable!

1. In Render dashboard, go to **"Environment"** tab (left sidebar)
2. Click **"Add Environment Variable"**
3. Add:
   - **Key:** `APP_URL`
   - **Value:** `https://nvg-prime-dispatch.onrender.com` (your actual URL)
4. Click **"Save Changes"**
5. Render will automatically redeploy (takes 1-2 minutes)

---

# PART 3: PUSH YOUR CODE (5 minutes)

## Step 16: Commit Your Changes

You have new deployment files that should be committed:

\\\powershell
cd "C:\IT12_project\justin backup project\IT12-backup-2026-01-05_194918"

# Check what's changed
git status

# Add all files
git add .

# Commit
git commit -m "feat: production deployment setup with Railway + Render"

# Push to GitHub
git push origin main
\\\

---

## Step 17: Trigger Render Deployment

1. Render automatically deploys when you push to GitHub
2. Go back to Render dashboard
3. You should see a new deployment starting
4. Wait for it to complete (3-5 minutes)

**OR** Use the automated script:

\\\powershell
.\deploy.ps1
\\\

---

# PART 4: TEST YOUR APPLICATION (5 minutes)

## Step 18: Access Your Application

1. Go to your Render URL:
   \\\
   https://nvg-prime-dispatch.onrender.com
   \\\
2. You should see the login page!

---

## Step 19: Test Login

### If You Have Existing Users:
Try logging in with your existing credentials from the backup

### If Fresh Database (No Users Yet):
You'll need to create an admin user. Go to Render Dashboard:

1. Click on your service
2. Click **"Shell"** tab (left sidebar)
3. Run these commands:

\\\ash
php artisan tinker
\\\

Then in tinker:
\\\php
\ = new App\Models\User();
\->name = 'Admin';
\->email = 'admin@nvg.com';
\->password = Hash::make('password123');
\->role = 'admin';
\->save();
exit
\\\

Now login with:
- **Email:** admin@nvg.com
- **Password:** password123

---

## Step 20: Test Key Features

After logging in, test these:

- ? Dashboard loads
- ? Navigate to Drivers page
- ? Navigate to Vehicles page
- ? Navigate to Delivery Requests
- ? Try creating a new driver
- ? Try viewing co-drivers
- ? Check if deletion approval works
- ? Check notifications

---

# ?? CONGRATULATIONS! YOU'RE DEPLOYED!

## ? What You've Accomplished:

- ? Railway MySQL database running
- ? Render web service deployed
- ? All 33 migrations ran successfully
- ? Application accessible on the internet
- ? Database connected and working
- ? All features functional

---

## ?? Your Deployment Architecture:

\\\
Internet Users
      ?
https://nvg-prime-dispatch.onrender.com
      ?
Render Web Service (Docker)
  - Laravel 12 App
  - PHP 8.2
  - All your features
      ?
Railway MySQL Database
  - All your data
  - 33 tables
  - Automated backups
\\\

---

## ?? TROUBLESHOOTING

### Issue: "This site can't be reached"
**Solution:** Wait 1-2 minutes if using free tier (cold start)

### Issue: "500 Internal Server Error"
**Solution:** 
\\\ash
# In Render Shell:
php artisan config:clear
php artisan cache:clear
php artisan migrate --force
\\\

### Issue: "CSRF Token Mismatch"
**Solution:**
1. Verify APP_URL is set correctly
2. Clear browser cookies
3. Try incognito/private window

### Issue: Can't Login
**Solution:**
- Create admin user using Render Shell (see Step 19)
- Or check if migrations ran successfully

### Issue: Assets Not Loading (No CSS/JS)
**Solution:**
- Check build logs for "npm run build" success
- Run in Shell: `php artisan storage:link`

---

## ?? NEXT STEPS

### Immediate:
1. ? Change default admin password
2. ? Create other user accounts
3. ? Test all features thoroughly
4. ? Add your actual data

### Soon:
1. Set up custom domain (optional)
2. Configure email SMTP (for real emails)
3. Set up Railway automated backups
4. Enable Render auto-deploy

### Future:
1. Upgrade to paid tiers if needed
2. Add monitoring/alerts
3. Set up staging environment
4. Configure OAuth (Google login)

---

## ?? SECURITY REMINDERS

- ? Your APP_KEY is unique (don't share it!)
- ? APP_DEBUG is false
- ? Database password is secure
- ? HTTPS is automatic (Render provides free SSL)
- ?? Change default passwords!
- ?? Don't commit .env to git!

---

## ?? COST SUMMARY

### Current Setup:
- **Railway MySQL:** \ free credit/month
- **Render Web (Free):** \/month
- **Total:** \/month

### Recommended Production:
- **Railway MySQL:** ~\-10/month
- **Render Web (Starter):** \/month
- **Total:** ~\-17/month

---

## ?? SUPPORT & RESOURCES

- **Render Dashboard:** https://dashboard.render.com
- **Railway Dashboard:** https://railway.app/dashboard
- **Render Docs:** https://render.com/docs
- **Railway Docs:** https://docs.railway.app
- **Your Repo:** https://github.com/Just-specs/It12_NVG_PRIME

---

## ? DEPLOYMENT COMPLETE!

**Your Application URL:**
\\\
https://nvg-prime-dispatch.onrender.com
\\\

**Railway Database:**
? Running and connected

**Status:**
?? LIVE and DEPLOYED!

---

**Deployment Guide Created:** January 05, 2026  
**By:** Rovo Dev  
**For:** IT12 NVG Prime Movers Dispatch System
