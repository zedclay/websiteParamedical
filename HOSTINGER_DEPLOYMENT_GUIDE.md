# 🚀 Hostinger Deployment Guide - Step by Step

Complete guide to deploy your React + Laravel application to Hostinger hosting.

## 📋 Prerequisites

- Hostinger hosting account (VPS or Shared Hosting with PHP support)
- FTP/SFTP access or File Manager access
- SSH access (recommended for VPS)
- Domain name configured
- Basic knowledge of command line

---

## 🔍 Step 1: Check Hostinger Requirements

### Verify Your Hosting Plan Supports:
- ✅ PHP 8.2 or higher
- ✅ MySQL/MariaDB database
- ✅ Composer support
- ✅ Node.js (for building frontend) - Check if available
- ✅ SSH access (preferred) or FTP/SFTP

### Check PHP Version:
1. Log into Hostinger hPanel
2. Go to **Advanced** → **PHP Configuration**
3. Select PHP 8.2 or higher
4. Note your PHP version

---

## 📦 Step 2: Prepare Your Project Locally

### 2.1 Build the Frontend

```bash
cd frontend
npm install
npm run build
```

This creates a `dist` folder with production-ready files.

### 2.2 Prepare Backend Files

```bash
cd backend
composer install --no-dev --optimize-autoloader
```

### 2.3 Create Production .env File

Create a `.env` file for production:

```env
APP_NAME="Institut Paramédical Sidi Bel Abbès"
APP_ENV=production
APP_KEY=base64:YOUR_GENERATED_KEY_HERE
APP_DEBUG=false
APP_URL=https://yourdomain.com

LOG_CHANNEL=stack
LOG_LEVEL=error

DB_CONNECTION=mysql
DB_HOST=localhost
DB_PORT=3306
DB_DATABASE=your_database_name
DB_USERNAME=your_database_user
DB_PASSWORD=your_database_password

BROADCAST_DRIVER=log
CACHE_DRIVER=file
FILESYSTEM_DISK=local
QUEUE_CONNECTION=sync
SESSION_DRIVER=file
SESSION_LIFETIME=120

MEMCACHED_HOST=127.0.0.1

REDIS_HOST=127.0.0.1
REDIS_PASSWORD=null
REDIS_PORT=6379

MAIL_MAILER=smtp
MAIL_HOST=smtp.hostinger.com
MAIL_PORT=587
MAIL_USERNAME=your_email_address
MAIL_PASSWORD=your_email_password
MAIL_ENCRYPTION=tls
MAIL_FROM_ADDRESS=noreply@yourdomain.com
MAIL_FROM_NAME="${APP_NAME}"

VITE_API_URL=https://yourdomain.com/api
```

### 2.4 Generate Application Key

```bash
cd backend
php artisan key:generate
```

Copy the generated key to your production `.env` file.

---

## 🗄️ Step 3: Set Up Database on Hostinger

### 3.1 Create Database

1. Log into Hostinger hPanel
2. Go to **Databases** → **MySQL Databases**
3. Click **Create New Database**
4. Enter database name (e.g., `institut_db`)
5. Create database user and password
6. **Note down these credentials** - you'll need them for `.env`

### 3.2 Import Database Schema

**Option A: Using phpMyAdmin**
1. Go to **Databases** → **phpMyAdmin**
2. Select your database
3. Click **Import** tab
4. Upload your database SQL file (if you have one)

**Option B: Using Command Line (if SSH available)**
```bash
mysql -u your_username -p your_database_name < database.sql
```

**Option C: Run Migrations via SSH**
```bash
cd /path/to/your/backend
php artisan migrate --force
php artisan db:seed
```

---

## 📤 Step 4: Upload Files to Hostinger

### 4.1 File Structure on Hostinger

Your domain's public folder structure should be:
```
public_html/
├── api/              (Laravel backend - public folder contents)
│   ├── index.php
│   ├── .htaccess
│   └── storage -> ../storage/app/public
├── assets/           (Frontend build files)
│   ├── index.html
│   ├── assets/
│   └── ...
└── storage/          (Laravel storage - outside public_html)
    └── app/
        └── public/
```

### 4.2 Upload Backend Files

**Using FTP/SFTP Client (FileZilla, WinSCP, etc.):**

1. Connect to your Hostinger server:
   - **Host**: `ftp.yourdomain.com` or IP address
   - **Username**: Your FTP username
   - **Password**: Your FTP password
   - **Port**: 21 (FTP) or 22 (SFTP)

2. Upload backend files:
   - Navigate to `public_html/api/` (or create subdomain `api.yourdomain.com`)
   - Upload contents of `backend/public/` folder
   - Upload backend root files (but NOT `vendor`, `node_modules`, `.env`)

3. Upload backend root (outside public_html):
   - Create folder: `laravel/` (or `backend/`)
   - Upload all backend files EXCEPT:
     - `public/` folder (already uploaded)
     - `node_modules/`
     - `.git/`
     - `.env` (create new one on server)

**Using Hostinger File Manager:**
1. Log into hPanel
2. Go to **Files** → **File Manager**
3. Navigate to `public_html`
4. Upload files via drag-and-drop or upload button

### 4.3 Upload Frontend Build Files

1. Navigate to `public_html/` (or create subdomain)
2. Upload ALL contents from `frontend/dist/` folder
3. Make sure `index.html` is in the root

### 4.4 Set Up Storage Symlink

**Via SSH:**
```bash
cd /home/username/public_html/api
php artisan storage:link
```

**Via File Manager:**
Create a symbolic link from `public_html/api/storage` to `laravel/storage/app/public`

---

## ⚙️ Step 5: Configure Environment Variables

### 5.1 Create .env File on Server

1. Navigate to your Laravel root folder (outside public_html)
2. Create `.env` file
3. Copy content from Step 2.3
4. Update with your actual values:
   - Database credentials
   - APP_URL (your domain)
   - Mail settings
   - APP_KEY (from Step 2.4)

### 5.2 Set File Permissions

**Via SSH:**
```bash
cd /path/to/laravel
chmod -R 755 storage bootstrap/cache
chown -R username:username storage bootstrap/cache
```

**Via File Manager:**
- Right-click `storage` folder → **Change Permissions** → Set to `755`
- Right-click `bootstrap/cache` → **Change Permissions** → Set to `755`

---

## 🔧 Step 6: Configure Web Server

### 6.1 Apache Configuration (.htaccess)

Create/update `.htaccess` in `public_html/api/`:

```apache
<IfModule mod_rewrite.c>
    <IfModule mod_negotiation.c>
        Options -MultiViews -Indexes
    </IfModule>

    RewriteEngine On

    # Handle Authorization Header
    RewriteCond %{HTTP:Authorization} .
    RewriteRule .* - [E=HTTP_AUTHORIZATION:%{HTTP:Authorization}]

    # Redirect Trailing Slashes If Not A Folder
    RewriteCond %{REQUEST_FILENAME} !-d
    RewriteCond %{REQUEST_URI} (.+)/$
    RewriteRule ^ %1 [L,R=301]

    # Send Requests To Front Controller...
    RewriteCond %{REQUEST_FILENAME} !-d
    RewriteCond %{REQUEST_FILENAME} !-f
    RewriteRule ^ index.php [L]
</IfModule>
```

### 6.2 Update Laravel Paths

Edit `public_html/api/index.php`:

```php
require __DIR__.'/../../laravel/vendor/autoload.php';
$app = require_once __DIR__.'/../../laravel/bootstrap/app.php';
```

Update paths based on your actual folder structure.

### 6.3 Configure Frontend API URL

Update `frontend/src/main.jsx` or build with correct API URL:

```javascript
axios.defaults.baseURL = 'https://yourdomain.com/api';
```

Rebuild frontend:
```bash
cd frontend
npm run build
```

Upload new build files.

---

## 🌐 Step 7: Set Up Domain/Subdomain

### Option A: Main Domain for Frontend, Subdomain for API

1. **Frontend**: `yourdomain.com` → points to `public_html/`
2. **API**: `api.yourdomain.com` → points to `public_html/api/`

**In Hostinger hPanel:**
1. Go to **Domains** → **Subdomains**
2. Create subdomain: `api`
3. Point to: `public_html/api`

### Option B: Subdomain for Frontend, Main Domain for API

1. **Frontend**: `app.yourdomain.com` → points to `public_html/app/`
2. **API**: `yourdomain.com/api` → points to `public_html/api/`

---

## 🔒 Step 8: Configure CORS (If Needed)

Update `backend/config/cors.php`:

```php
'paths' => ['api/*', 'sanctum/csrf-cookie'],
'allowed_methods' => ['*'],
'allowed_origins' => ['https://yourdomain.com'],
'allowed_origins_patterns' => [],
'allowed_headers' => ['*'],
'exposed_headers' => [],
'max_age' => 0,
'supports_credentials' => true,
```

---

## ✅ Step 9: Final Configuration

### 9.1 Clear Cache

**Via SSH:**
```bash
cd /path/to/laravel
php artisan config:cache
php artisan route:cache
php artisan view:cache
php artisan optimize
```

### 9.2 Run Migrations

```bash
php artisan migrate --force
php artisan db:seed
```

### 9.3 Test API Endpoint

Visit: `https://yourdomain.com/api/public/filieres`

Should return JSON data.

---

## 🧪 Step 10: Testing

### 10.1 Test Frontend
1. Visit `https://yourdomain.com`
2. Check if homepage loads
3. Test navigation
4. Check if API calls work (open browser console)

### 10.2 Test Backend API
1. Visit `https://yourdomain.com/api/public/filieres`
2. Should see JSON response
3. Test login endpoint

### 10.3 Test File Uploads
1. Log in as admin
2. Try uploading a note
3. Check if files are stored correctly

---

## 🔧 Troubleshooting

### Issue: 500 Internal Server Error

**Solutions:**
1. Check `.env` file exists and is configured correctly
2. Check file permissions:
   ```bash
   chmod -R 755 storage bootstrap/cache
   ```
3. Check Laravel logs: `storage/logs/laravel.log`
4. Enable debug temporarily: `APP_DEBUG=true` in `.env`

### Issue: API Not Found (404)

**Solutions:**
1. Check `.htaccess` file exists in `public_html/api/`
2. Verify mod_rewrite is enabled
3. Check API routes: `php artisan route:list`

### Issue: CORS Errors

**Solutions:**
1. Update `config/cors.php` with correct origins
2. Clear config cache: `php artisan config:clear`
3. Check frontend API URL matches backend domain

### Issue: Database Connection Failed

**Solutions:**
1. Verify database credentials in `.env`
2. Check database host (might be `localhost` or specific IP)
3. Ensure database user has proper permissions
4. Test connection via phpMyAdmin

### Issue: Storage Files Not Accessible

**Solutions:**
1. Create storage symlink: `php artisan storage:link`
2. Check `storage/app/public` permissions
3. Verify symlink path is correct

---

## 📝 Step 11: SSL Certificate (HTTPS)

### Enable SSL in Hostinger:

1. Go to **SSL** in hPanel
2. Click **Install SSL Certificate**
3. Select **Let's Encrypt** (free)
4. Enable **Force HTTPS Redirect**

### Update .env:
```env
APP_URL=https://yourdomain.com
```

---

## 🔄 Step 12: Automated Deployment (Optional)

### Using Git (if SSH available):

```bash
# On server
cd /path/to/laravel
git pull origin main
composer install --no-dev --optimize-autoloader
php artisan migrate --force
php artisan optimize
```

### Using GitHub Actions:

Create `.github/workflows/deploy.yml`:

```yaml
name: Deploy to Hostinger

on:
  push:
    branches: [ main ]

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      
      - name: Deploy via FTP
        uses: SamKirkland/FTP-Deploy-Action@4.0.0
        with:
          server: ${{ secrets.FTP_SERVER }}
          username: ${{ secrets.FTP_USERNAME }}
          password: ${{ secrets.FTP_PASSWORD }}
          local-dir: ./
```

---

## 📊 Step 13: Performance Optimization

### 13.1 Enable Caching

```bash
php artisan config:cache
php artisan route:cache
php artisan view:cache
```

### 13.2 Optimize Autoloader

```bash
composer install --optimize-autoloader --no-dev
```

### 13.3 Frontend Optimization

- Minify CSS/JS (already done by Vite build)
- Enable Gzip compression (via .htaccess)
- Use CDN for static assets (optional)

---

## 🔐 Step 14: Security Checklist

- [ ] `APP_DEBUG=false` in production
- [ ] Strong `APP_KEY` generated
- [ ] Database credentials secure
- [ ] File permissions set correctly (755 for folders, 644 for files)
- [ ] `.env` file not accessible via web
- [ ] SSL certificate installed
- [ ] Regular backups configured
- [ ] Strong admin password set

---

## 📞 Support

If you encounter issues:

1. **Check Laravel Logs**: `storage/logs/laravel.log`
2. **Check Hostinger Error Logs**: hPanel → **Advanced** → **Error Log**
3. **Contact Hostinger Support**: Available 24/7 via chat
4. **Check Laravel Documentation**: https://laravel.com/docs

---

## 🎉 Success!

Your application should now be live at:
- **Frontend**: `https://yourdomain.com`
- **API**: `https://yourdomain.com/api` or `https://api.yourdomain.com`

**Next Steps:**
1. Test all functionality
2. Set up regular backups
3. Monitor error logs
4. Configure email notifications
5. Set up monitoring (optional)

---

## 📋 Quick Reference Commands

```bash
# Clear all caches
php artisan optimize:clear

# Cache everything
php artisan optimize

# Run migrations
php artisan migrate --force

# Seed database
php artisan db:seed

# Create storage link
php artisan storage:link

# Check routes
php artisan route:list

# Check configuration
php artisan config:show
```

---

**Last Updated**: December 2024
**For**: Institut Paramédical Sidi Bel Abbès Website

