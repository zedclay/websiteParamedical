# Complete Routing Solution

## Step 1: Check Laravel Routes (Diagnostic)

First, let's see what routes Laravel has registered:

```bash
cd ~/domains/infspsb.com/public_html/api
php artisan route:list | grep -E "announcements|filieres|public"
```

This will show the exact route paths Laravel expects.

## Step 2: Understanding the Route Structure

Based on the working URL `/api/public/index.php/api/public/announcements`, Laravel expects `/api/public/announcements`.

Since Laravel has `apiPrefix: 'api'` and routes are defined as `/public/announcements`, the full route is `/api/public/announcements`.

## Step 3: The Fix - Remove apiPrefix

The cleanest solution is to remove `apiPrefix` from Laravel since URLs already include `/api/`:

```bash
cd ~/domains/infspsb.com/public_html/api

# Backup bootstrap file (already done)
# Now edit to remove apiPrefix

# Use sed to comment out apiPrefix line
sed -i "s/        apiPrefix: 'api',/        \/\/ apiPrefix: 'api', \/\/ Removed - URL already has \/api\//" bootstrap/app.php

# Or manually edit - comment out line 13:
# Change: apiPrefix: 'api',
# To:     // apiPrefix: 'api',  // Removed - URL already has /api/
```

Then routes defined as `/public/announcements` will be just `/public/announcements` (no auto-prefix).

## Step 4: Fix .htaccess to Pass Path Correctly

```bash
cd ~/domains/infspsb.com/public_html

cat > .htaccess << 'HTEOF'
<IfModule mod_rewrite.c>
    RewriteEngine On
    RewriteBase /

    # Route /api/* requests to Laravel
    RewriteCond %{REQUEST_URI} ^/api
    RewriteCond %{REQUEST_FILENAME} !-f
    RewriteCond %{REQUEST_FILENAME} !-d
    RewriteRule ^api/(.*)$ api/public/index.php/$1 [L,QSA]

    # Handle React Router (Frontend)
    RewriteCond %{REQUEST_FILENAME} !-f
    RewriteCond %{REQUEST_FILENAME} !-d
    RewriteCond %{REQUEST_URI} !^/api
    RewriteRule . /index.html [L]
</IfModule>
HTEOF
```

With apiPrefix removed:
- URL: `/api/public/announcements`
- .htaccess routes to: `api/public/index.php/public/announcements`
- Laravel receives: `/public/announcements`
- Route matches: ✅

## Step 5: Clear Cache and Test

```bash
cd ~/domains/infspsb.com/public_html/api
php artisan config:clear
php artisan route:clear
php artisan cache:clear

# Test
curl https://infspsb.com/api/public/announcements
```

## Alternative: Keep apiPrefix and Fix Routing

If you want to keep apiPrefix, we need a different approach. But removing it is simpler.

