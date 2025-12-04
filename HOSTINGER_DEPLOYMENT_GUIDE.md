# 🚀 Hostinger Deployment Guide - Step by Step

## 📋 Prerequisites
- ✅ Project files uploaded to Hostinger File Manager
- ✅ Hostinger hosting account with PHP 8.1+ support
- ✅ MySQL database created in Hostinger
- ✅ Domain name configured
- ✅ SSH access enabled (recommended) or Terminal access

## ⚠️ Important Notes
- Hostinger shared hosting has limitations
- You may need **VPS** or **Business Hosting** for full Laravel support
- Check your hosting plan supports:
  - PHP 8.1+ with required extensions
  - Composer
  - Node.js (for building frontend)
  - SSH access

---

## Step 1: Organize Your Files Structure

### Current Structure in File Manager:
```
public_html/
├── backend/
├── frontend/
└── (other files)
```

### Recommended Structure for Hostinger:
```
public_html/
├── api/              (Backend Laravel files)
├── (Frontend build files - dist folder)
└── .htaccess        (Main .htaccess)
```

**Action Required:**
1. In Hostinger File Manager, create a folder called `api` inside `public_html`
2. Move all `backend` folder contents to `public_html/api`
3. Keep `frontend` folder separate for now (we'll build it later)

---

## Step 2: Create MySQL Database

1. **Login to Hostinger hPanel**
2. Go to **"Databases"** → **"MySQL Databases"**
3. Click **"Create New Database"**
4. Fill in:
   - **Database Name**: `institut_db` (or your preferred name)
   - **Database User**: Create a new user
   - **Password**: Create a strong password
5. **Note down these credentials:**
   - Database Name: `u123456789_institut` (example)
   - Database User: `u123456789_admin`
   - Database Password: `your_password`
   - Database Host: Usually `localhost` or `127.0.0.1`

---

## Step 3: Configure Backend (Laravel)

### 3.1 Navigate to Backend Folder
In File Manager, go to `public_html/api`

### 3.2 Create `.env` File
1. Look for `.env.example` file
2. Copy it and rename to `.env`
3. Edit `.env` file with these settings:

```env
APP_NAME="Institut Paramédical Sidi Bel Abbès"
APP_ENV=production
APP_KEY=
APP_DEBUG=false
APP_URL=https://yourdomain.com

LOG_CHANNEL=stack
LOG_LEVEL=error

DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=u123456789_institut
DB_USERNAME=u123456789_admin
DB_PASSWORD=your_password

BROADCAST_DRIVER=log
CACHE_DRIVER=file
FILESYSTEM_DISK=local
QUEUE_CONNECTION=sync
SESSION_DRIVER=file
SESSION_LIFETIME=120

MAIL_MAILER=smtp
MAIL_HOST=smtp.hostinger.com
MAIL_PORT=587
MAIL_USERNAME=noreply@yourdomain.com
MAIL_PASSWORD=your_email_password
MAIL_ENCRYPTION=tls
MAIL_FROM_ADDRESS=noreply@yourdomain.com
MAIL_FROM_NAME="${APP_NAME}"
```

**Important:** Replace:
- `yourdomain.com` with your actual domain
- Database credentials with your Hostinger database credentials
- `APP_KEY` will be generated in next step

### 3.3 Generate Application Key
You need to run this command. **SSH** or **Terminal** in Hostinger:

**Option A: Using SSH (Recommended)**
1. In hPanel, go to **"Advanced"** → **"SSH Access"**
2. Enable SSH if not already enabled
3. Connect via SSH:
   ```bash
   ssh u123456789@yourdomain.com
   ```
4. Navigate to backend:
   ```bash
   cd public_html/api
   ```
5. Generate key:
   ```bash
   php artisan key:generate
   ```

**Option B: Using Hostinger Terminal**
1. In hPanel, go to **"Advanced"** → **"Terminal"**
2. Navigate to backend:
   ```bash
   cd public_html/api
   ```
3. Generate key:
   ```bash
   php artisan key:generate
   ```

### 3.4 Set File Permissions
Run these commands via SSH/Terminal:

**Via SSH:**
```bash
ssh u355260817@82.112.243.138 -p 65002
cd public_html/api
chmod -R 755 storage
chmod -R 755 bootstrap/cache
```

**Or via Hostinger Terminal:**
```bash
cd public_html/api
chmod -R 755 storage
chmod -R 755 bootstrap/cache
```

**Or in File Manager:**
- Right-click `storage` folder → **Permissions** → Set to `755`
- Right-click `bootstrap/cache` folder → **Permissions** → Set to `755`

### 3.5 Run Database Migrations
**Via SSH:**
```bash
ssh u355260817@82.112.243.138 -p 65002
cd public_html/api
php artisan migrate --force
php artisan db:seed --force
```

**Or via Hostinger Terminal:**
```bash
cd public_html/api
php artisan migrate --force
php artisan db:seed --force
```

### 3.6 Create Storage Link
**Via SSH:**
```bash
ssh u355260817@82.112.243.138 -p 65002
cd public_html/api
php artisan storage:link
```

**Or via Hostinger Terminal:**
```bash
cd public_html/api
php artisan storage:link
```

### 3.7 Optimize Laravel
**Via SSH:**
```bash
ssh u355260817@82.112.243.138 -p 65002
cd public_html/api
php artisan config:cache
php artisan route:cache
php artisan view:cache
```

**Or via Hostinger Terminal:**
```bash
cd public_html/api
php artisan config:cache
php artisan route:cache
php artisan view:cache
```

---

## Step 4: Build Frontend (React)

### 4.1 Install Node.js Dependencies
You need to build the frontend locally or use Hostinger's Node.js support:

**Option A: Build Locally (Recommended)**
1. On your local computer:
   ```bash
   cd frontend
   npm install
   ```
2. Create `.env` file in `frontend` folder:
   ```env
   VITE_API_URL=https://yourdomain.com/api
   ```
3. Build for production:
   ```bash
   npm run build
   ```
4. This creates a `dist` folder
5. Upload the contents of `dist` folder to `public_html/`

**Option B: Build on Hostinger (if Node.js is available)**
1. Via SSH:
   ```bash
   cd public_html/frontend
   npm install
   ```
2. Create `.env`:
   ```env
   VITE_API_URL=https://yourdomain.com/api
   ```
3. Build:
   ```bash
   npm run build
   ```
4. Move `dist` contents to `public_html/`:
   ```bash
   cp -r dist/* ../public_html/
   ```

---

## Step 5: Configure .htaccess Files

### 5.1 Main .htaccess (in public_html/)
Create/edit `.htaccess` in `public_html/`:

```apache
<IfModule mod_rewrite.c>
    RewriteEngine On
    RewriteBase /

    # Handle React Router (Frontend)
    RewriteCond %{REQUEST_FILENAME} !-f
    RewriteCond %{REQUEST_FILENAME} !-d
    RewriteCond %{REQUEST_URI} !^/api
    RewriteRule . /index.html [L]

    # API Proxy to Laravel
    RewriteCond %{REQUEST_URI} ^/api
    RewriteRule ^/api/(.*)$ /api/public/index.php [L]
</IfModule>
```

### 5.2 Backend .htaccess (in public_html/api/public/)
Ensure this `.htaccess` exists in `public_html/api/public/`:

```apache
<IfModule mod_rewrite.c>
    <IfModule mod_negotiation.c>
        Options -MultiViews -Indexes
    </IfModule>

    RewriteEngine On

    # Handle Authorization Header
    RewriteCond %{HTTP:Authorization .
    RewriteRule .* - [E=HTTP_AUTHORIZATION:%{HTTP:Authorization}]

    # Redirect Trailing Slashes If Not A Folder...
    RewriteCond %{REQUEST_FILENAME} !-d
    RewriteCond %{REQUEST_URI} (.+)/$
    RewriteRule ^ %1 [L,R=301]

    # Send Requests To Front Controller...
    RewriteCond %{REQUEST_FILENAME} !-d
    RewriteCond %{REQUEST_FILENAME} !-f
    RewriteRule ^ index.php [L]
</IfModule>
```

---

## Step 6: Configure Laravel Public Folder

**Important:** Laravel serves from `public` folder. For Hostinger, you have two options:

### Option A: Use Subdomain (RECOMMENDED - Easier)
1. Create subdomain `api.yourdomain.com` in Hostinger
2. Point subdomain to `public_html/api/public`
3. Update frontend `.env`:
   ```env
   VITE_API_URL=https://api.yourdomain.com
   ```
4. Rebuild frontend with new API URL

### Option B: Use /api Path (Current Setup)
1. Keep Laravel in `public_html/api/`
2. Ensure `public_html/api/public/index.php` exists
3. Update `.htaccess` to route `/api/*` to Laravel (already configured in Step 5)
4. Update `public_html/api/public/index.php` if needed:
   ```php
   require __DIR__.'/../../vendor/autoload.php';
   $app = require_once __DIR__.'/../../bootstrap/app.php';
   ```

---

## Step 7: Update Frontend API URL

After building frontend, ensure the API URL is correct:

1. In `public_html/index.html` (or your built files)
2. Check that API calls point to: `https://yourdomain.com/api`

Or set environment variable before building:
```env
VITE_API_URL=https://yourdomain.com/api
```

---

## Step 8: Test Your Deployment

### 8.1 Test Frontend
1. Visit: `https://yourdomain.com`
2. Should see the home page

### 8.2 Test Backend API
1. Visit: `https://yourdomain.com/api/public/filieres`
2. Should return JSON data

### 8.3 Test Login
1. Go to: `https://yourdomain.com/login`
2. Try logging in with:
   - **Admin**: `admin@institut-paramedical-sba.dz` / `admin123`
   - **Student**: `ahmed.benali@student.institut.dz` / `student123`

---

## Step 9: Alternative Setup (Using Subdomain for API)

**This is the EASIEST approach for Hostinger:**

### 9.1 Create API Subdomain
1. In hPanel → **"Domains"** → **"Subdomains"**
2. Create subdomain: `api`
3. Point to: `public_html/api/public`

### 9.2 Update Frontend API URL
1. Edit `frontend/.env`:
   ```env
   VITE_API_URL=https://api.yourdomain.com
   ```
2. Rebuild frontend:
   ```bash
   npm run build
   ```
3. Upload `dist` contents to `public_html/`

### 9.3 Update Laravel .env
```env
APP_URL=https://api.yourdomain.com
```

### 9.4 Main Site .htaccess (Simpler)
```apache
<IfModule mod_rewrite.c>
    RewriteEngine On
    RewriteBase /
    
    # Handle React Router
    RewriteCond %{REQUEST_FILENAME} !-f
    RewriteCond %{REQUEST_FILENAME} !-d
    RewriteRule . /index.html [L]
</IfModule>
```

---

## Step 10: Fix Common Issues

### Issue 1: 500 Internal Server Error
**Solution:**
1. Check `.env` file exists and is configured correctly
2. Check file permissions (storage, bootstrap/cache should be 755)
3. Check error logs in `public_html/api/storage/logs/laravel.log`

### Issue 2: API Not Found (404)
**Solution:**
1. Verify `.htaccess` files are correct
2. Check that Laravel routes are cached: `php artisan route:cache`
3. Ensure `public_html/api/public/index.php` exists

### Issue 3: CORS Errors
**Solution:**
1. Check `public_html/api/config/cors.php`
2. Set allowed origins to your domain
3. Clear config cache: `php artisan config:clear`

### Issue 4: Database Connection Failed
**Solution:**
1. Verify database credentials in `.env`
2. Check database host (might be `localhost` instead of `127.0.0.1`)
3. Ensure database user has proper permissions

### Issue 5: Storage Files Not Accessible
**Solution:**
1. Run: `php artisan storage:link`
2. Check permissions on `storage` folder
3. Verify symlink exists: `public_html/storage` → `public_html/api/storage/app/public`

---

## Step 11: Security Checklist

- [ ] Change `APP_DEBUG=false` in `.env`
- [ ] Set strong `APP_KEY`
- [ ] Change default admin password
- [ ] Set proper file permissions (755 for folders, 644 for files)
- [ ] Enable HTTPS/SSL certificate
- [ ] Hide `.env` file from public access
- [ ] Set up regular database backups

---

## Step 12: Set Up Cron Jobs (Optional)

For scheduled tasks, add to Hostinger Cron Jobs:

1. In hPanel, go to **"Advanced"** → **"Cron Jobs"**
2. Add new cron:
   ```
   * * * * * cd /home/u123456789/public_html/api && php artisan schedule:run >> /dev/null 2>&1
   ```

---

## Step 13: Enable SSL Certificate

1. In hPanel, go to **"SSL"**
2. Enable **"Free SSL"** (Let's Encrypt)
3. Wait for activation
4. Update `.env`: `APP_URL=https://yourdomain.com`

---

## Quick Reference Commands

```bash
# Navigate to backend
cd public_html/api

# Generate app key
php artisan key:generate

# Run migrations
php artisan migrate --force

# Seed database
php artisan db:seed --force

# Clear cache
php artisan cache:clear
php artisan config:clear
php artisan route:clear
php artisan view:clear

# Optimize
php artisan config:cache
php artisan route:cache
php artisan view:cache

# Set permissions
chmod -R 755 storage bootstrap/cache
```

---

## File Structure After Deployment

```
public_html/
├── .htaccess                    (Main routing)
├── index.html                   (React app entry)
├── assets/                      (React build assets)
├── api/                         (Laravel backend)
│   ├── app/
│   ├── bootstrap/
│   ├── config/
│   ├── database/
│   ├── public/
│   │   ├── index.php
│   │   └── .htaccess
│   ├── resources/
│   ├── routes/
│   ├── storage/
│   ├── vendor/
│   ├── .env
│   └── composer.json
└── storage/                     (Symlink to api/storage/app/public)
```

---

## Support & Troubleshooting

### Check Laravel Logs
```bash
tail -f public_html/api/storage/logs/laravel.log
```

### Check PHP Version
Hostinger should have PHP 8.1+:
```bash
php -v
```

### Check Composer
```bash
composer --version
```

### Test Database Connection
```bash
cd public_html/api
php artisan tinker
>>> DB::connection()->getPdo();
```

---

## 📝 Summary: What You Need to Do Next

Since you've already uploaded files, here's your action checklist:

### ✅ Immediate Actions:
1. **Create MySQL Database** in Hostinger hPanel
2. **Create `.env` file** in `public_html/api/` folder
3. **Set database credentials** in `.env`
4. **Run via SSH/Terminal:**
   ```bash
   cd public_html/api
   php artisan key:generate
   php artisan migrate --force
   php artisan db:seed --force
   php artisan storage:link
   chmod -R 755 storage bootstrap/cache
   ```
5. **Build frontend locally** and upload `dist` folder contents to `public_html/`
6. **Create/update `.htaccess`** files
7. **Test your site**

### 🎯 Recommended: Use Subdomain
- Create `api.yourdomain.com` subdomain
- Point it to `public_html/api/public`
- Update frontend API URL to `https://api.yourdomain.com`
- Much simpler routing!

---

## Next Steps After Deployment

1. ✅ Test all functionality
2. ✅ Change default passwords
3. ✅ Set up email configuration
4. ✅ Configure backups
5. ✅ Monitor error logs
6. ✅ Set up monitoring (optional)

---

**Need Help?** Check Hostinger's documentation or contact their support for PHP/MySQL configuration assistance.

