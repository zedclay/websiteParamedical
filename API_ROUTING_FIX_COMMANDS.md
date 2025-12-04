# API Routing Fix - Exact Commands

## Problem
Accessing `https://infspsb.com/api/public/announcements` returns 404 because routing isn't configured.

## Solution: Fix .htaccess Routing

### Step 1: Check Laravel Structure

```bash
cd ~/domains/infspsb.com/public_html
ls -la api/public/index.php
ls -la api/public/.htaccess
```

### Step 2: Fix Main .htaccess (Routes /api/* to Laravel)

```bash
cd ~/domains/infspsb.com/public_html

cat > .htaccess << 'HTEOF'
<IfModule mod_rewrite.c>
    RewriteEngine On
    RewriteBase /

    # Route /api/* requests to Laravel public/index.php
    RewriteCond %{REQUEST_URI} ^/api
    RewriteRule ^api/(.*)$ api/public/index.php/$1 [L,QSA]

    # Handle React Router (Frontend) - only for non-API routes
    RewriteCond %{REQUEST_FILENAME} !-f
    RewriteCond %{REQUEST_FILENAME} !-d
    RewriteCond %{REQUEST_URI} !^/api
    RewriteRule . /index.html [L]
</IfModule>
HTEOF
```

### Step 3: Ensure Laravel's .htaccess Exists

```bash
cd ~/domains/infspsb.com/public_html/api/public

# Check if .htaccess exists, if not create it
cat > .htaccess << 'HTEOF'
<IfModule mod_rewrite.c>
    <IfModule mod_negotiation.c>
        Options -MultiViews -Indexes
    </IfModule>

    RewriteEngine On

    # Handle Authorization Header
    RewriteCond %{HTTP:Authorization} .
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
HTEOF
```

### Step 4: Update Laravel's index.php Path (if needed)

The issue might be that Laravel's index.php needs to know where it is. Check:

```bash
cd ~/domains/infspsb.com/public_html/api/public
cat index.php | head -20
```

If the paths are wrong, we might need to update it. But first, let's test the routing.

### Step 5: Test the Fix

After making these changes:

```bash
# Test 1: Check if Laravel responds
curl -I https://infspsb.com/api/public/index.php

# Test 2: Test API endpoint
curl https://infspsb.com/api/public/announcements

# Should return JSON, not HTML 404
```

## Alternative: Use Direct Path

If the above doesn't work, we can test Laravel directly:

```bash
# Test Laravel's health check
curl https://infspsb.com/api/public/index.php/up

# Test API route with full path
curl "https://infspsb.com/api/public/index.php/api/public/announcements"
```

## If Still Not Working: Check Laravel Routes

```bash
cd ~/domains/infspsb.com/public_html/api
php artisan route:list | grep announcements
```

This will show all registered routes and their URLs.

