# Correct Routing Fix

## Understanding the Problem

The working URL `/api/public/index.php/api/public/announcements` tells us:
- Laravel receives `/api/public/announcements` as the route path
- Laravel has `apiPrefix: 'api'` configured
- Routes are defined as `/public/announcements` which become `/api/public/announcements`

## The Fix

We need to route `/api/public/announcements` to Laravel so it receives the path correctly. 

The issue is that when we rewrite to `api/public/index.php/api/$1`, Laravel might not be receiving it correctly.

Let's check Laravel routes first, then fix the routing.

### Step 1: Check What Routes Laravel Has Registered

```bash
cd ~/domains/infspsb.com/public_html/api
php artisan route:list | grep -E "announcements|public"
```

This shows the exact route patterns.

### Step 2: Fix .htaccess - Simpler Approach

The simplest fix is to pass the full request URI to Laravel:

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

But wait - this passes `/public/announcements` to Laravel, not `/api/public/announcements`.

### Step 3: Remove apiPrefix from Laravel

Since the URL structure already includes `/api/`, we should remove the apiPrefix:

```bash
cd ~/domains/infspsb.com/public_html/api

# Edit bootstrap/app.php - remove or comment out apiPrefix line
sed -i "s/apiPrefix: 'api',/\/\/ apiPrefix: 'api', \/\/ Removed - URL already has \/api\//" bootstrap/app.php
```

Then routes defined as `/public/announcements` will be `/public/announcements`, and with URL `/api/public/announcements`, Laravel will receive `/public/announcements`.

Actually, let me think about this more carefully. The simplest solution is to check what routes Laravel actually has.

