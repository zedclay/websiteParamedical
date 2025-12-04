# Complete Verification & Deployment Guide

## 🎯 Part 1: Verify Backend is Working

### Step 1: Check Database Tables & Data

Run on Hostinger server:

```bash
cd ~/domains/infspsb.com/public_html/api

# Check migration status
php artisan migrate:status

# Check database directly
mysql -u u355260817_institut_db -p u355260817_institut_db
```

Enter password: `GodGod1998@@`

Then in MySQL:
```sql
SHOW TABLES;
SELECT COUNT(*) as users FROM users;
SELECT COUNT(*) as filieres FROM filieres;
SELECT COUNT(*) as announcements FROM announcements;
SELECT COUNT(*) as specialities FROM specialities;
exit
```

**Expected:** You should see multiple tables and counts > 0 for users, filieres, announcements.

---

### Step 2: Test API Endpoints

From your Mac terminal (or server), test the API:

```bash
# Test 1: Public Filieres
curl https://infspsb.com/api/public/filieres

# Test 2: Public Announcements
curl https://infspsb.com/api/public/announcements

# Test 3: Public Specialities
curl https://infspsb.com/api/public/specialities

# Test 4: Check API response headers
curl -I https://infspsb.com/api/public/filieres
```

**Expected Results:**
- ✅ Returns JSON data (not HTML error pages)
- ✅ HTTP 200 status code
- ✅ No 500 errors
- ✅ Data arrays with content

---

### Step 3: Test Admin Login (Optional)

```bash
curl -X POST https://infspsb.com/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"admin@infspsb.com","password":"your_admin_password"}'
```

**Note:** You need to know the admin password from your seeders or create one.

---

## 🎨 Part 2: Check & Deploy Frontend

### Step 1: Check if Frontend is Built on Server

On Hostinger server:

```bash
cd ~/domains/infspsb.com/public_html/frontend

# Check if dist folder has built files
ls -la dist/

# Check if index.html exists
test -f dist/index.html && echo "✅ BUILT" || echo "❌ NEEDS BUILD"
```

**If you see `dist/index.html`:** Frontend is already built! Skip to Step 3.

**If dist folder is empty or missing:** Build it locally (Step 2).

---

### Step 2: Build Frontend Locally (On Your Mac)

If frontend is NOT built, build it on your Mac:

```bash
cd /Users/mac/Desktop/kourtichapp/siteweb/frontend

# Install dependencies (if not already done)
npm install

# Create production .env file
cat > .env << 'ENVEOF'
VITE_API_URL=https://infspsb.com/api
ENVEOF

# Build for production
npm run build
```

This creates a `dist` folder with all built files.

**Then upload to Hostinger:**
- Use File Manager to upload `dist` folder contents to `public_html/`
- OR use SSH/SCP to copy files

---

### Step 3: Deploy Frontend Files

On Hostinger server:

```bash
cd ~/domains/infspsb.com/public_html

# Copy frontend dist files to root (if not already there)
cp -r frontend/dist/* .

# Or if files are already in root, verify
ls -la index.html
```

---

### Step 4: Configure .htaccess for Frontend

Create/update `.htaccess` in `public_html/`:

```bash
cd ~/domains/infspsb.com/public_html

cat > .htaccess << 'HTEOF'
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
    RewriteRule ^api/(.*)$ /api/public/index.php/$1 [L]
</IfModule>
HTEOF
```

---

### Step 5: Verify Frontend Works

1. **Check if frontend loads:**
   ```bash
   curl -I https://infspsb.com/
   ```
   Should return 200 OK.

2. **Visit in browser:**
   - Go to `https://infspsb.com/`
   - Should see the homepage
   - Check browser console (F12) for errors

3. **Test API connection:**
   - Open browser console
   - Check Network tab
   - Visit pages that load data (Home, Filieres, Announcements)
   - Should see API calls to `/api/public/...` endpoints

---

## 🔍 Troubleshooting

### Backend Issues:

**Problem:** API returns 500 error
- Check Laravel logs: `tail -f ~/domains/infspsb.com/public_html/api/storage/logs/laravel.log`
- Verify `.env` file has correct database credentials
- Check file permissions: `chmod -R 755 storage bootstrap/cache`

**Problem:** API returns 404
- Check `.htaccess` in `api/public/` exists
- Verify routes are correct in `routes/api.php`

**Problem:** Empty database
- Run seeder again: `php artisan db:seed --force`

---

### Frontend Issues:

**Problem:** Blank page
- Check browser console for errors
- Verify `index.html` exists in `public_html/`
- Check `.htaccess` rewrites are working

**Problem:** API calls failing (CORS errors)
- Check if API URL is correct: `https://infspsb.com/api`
- Verify CORS settings in Laravel (should already be configured)

**Problem:** Routes show 404
- Verify `.htaccess` in `public_html/` is configured correctly
- Check React Router is working

---

## ✅ Success Checklist

- [ ] All database tables exist
- [ ] Database has seeded data (users, filieres, announcements)
- [ ] API endpoints return JSON (not errors)
- [ ] Frontend is built (`dist` folder exists)
- [ ] Frontend files are in `public_html/`
- [ ] `.htaccess` is configured
- [ ] Website loads at `https://infspsb.com/`
- [ ] API calls work from frontend
- [ ] No console errors in browser

