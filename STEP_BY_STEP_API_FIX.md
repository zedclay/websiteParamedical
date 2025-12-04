# Step-by-Step API Routing Fix

## The Problem
When accessing `https://infspsb.com/api/public/announcements`, you get a 404 error because the request isn't being routed to Laravel correctly.

## The Fix

Run these commands **one by one** on your Hostinger server:

### Step 1: Fix the Main .htaccess File

```bash
cd ~/domains/infspsb.com/public_html

cat > .htaccess << 'HTEOF'
<IfModule mod_rewrite.c>
    RewriteEngine On
    RewriteBase /

    # Route /api/* requests to Laravel
    RewriteCond %{REQUEST_URI} ^/api
    RewriteRule ^api/(.*)$ api/public/index.php/$1 [L,QSA]

    # Handle React Router (Frontend)
    RewriteCond %{REQUEST_FILENAME} !-f
    RewriteCond %{REQUEST_FILENAME} !-d
    RewriteCond %{REQUEST_URI} !^/api
    RewriteRule . /index.html [L]
</IfModule>
HTEOF
```

### Step 2: Verify Laravel .htaccess Exists

```bash
cd ~/domains/infspsb.com/public_html/api/public

# Check if .htaccess exists
ls -la .htaccess

# If it doesn't exist or is wrong, create it:
cat > .htaccess << 'HTEOF'
<IfModule mod_rewrite.c>
    <IfModule mod_negotiation.c>
        Options -MultiViews -Indexes
    </IfModule>

    RewriteEngine On

    # Handle Authorization Header
    RewriteCond %{HTTP:Authorization} .
    RewriteRule .* - [E=HTTP_AUTHORIZATION:%{HTTP:Authorization}]

    # Redirect Trailing Slashes...
    RewriteCond %{REQUEST_FILENAME} !-d
    RewriteCond %{REQUEST_URI} (.+)/$
    RewriteRule ^ %1 [L,R=301]

    # Send Requests To Front Controller...
    RewriteCond %{REQUEST_FILENAME} !-d
    RewriteCond %{REQUEST_FILENAME} !-f
    RewriteRule ^ index.php [L]
</IfModule>
HTEOF
```

### Step 3: Test the API

```bash
# Test if API works now
curl https://infspsb.com/api/public/announcements
```

**Expected:** Should return JSON data, not HTML 404 page.

### Step 4: Check Laravel Routes (If Still Not Working)

```bash
cd ~/domains/infspsb.com/public_html/api

# List all routes to verify they're registered
php artisan route:list | grep -E "announcements|filieres"
```

This will show you what routes Laravel has registered.

### Step 5: Check Laravel Logs (If Still Failing)

```bash
cd ~/domains/infspsb.com/public_html/api

# View latest errors
tail -50 storage/logs/laravel.log
```

## What Should Happen

After Step 1 and 2:
- ✅ Requests to `https://infspsb.com/api/*` should route to Laravel
- ✅ Laravel should process the request and return JSON
- ✅ No more 404 HTML pages

## If It Still Doesn't Work

Run this diagnostic:

```bash
cd ~/domains/infspsb.com/public_html/api

# Check if Laravel can see routes
php artisan route:list

# Check Laravel configuration
php artisan config:show app.url

# Test direct access to index.php
curl -v "https://infspsb.com/api/public/index.php/up"
```

Share the output and I'll help debug further!

