# Fix API Routing Issue

## Problem
API endpoints return 404 because routing is not configured correctly.

When accessing `https://infspsb.com/api/public/announcements`, it should route to Laravel's `public/index.php`, but it's not.

## Root Cause
The `.htaccess` files and Laravel routing need to be configured to properly route `/api/*` requests.

## Solution: Fix Routing Configuration

### Step 1: Check Current Directory Structure

On server, verify:
```bash
cd ~/domains/infspsb.com/public_html
ls -la api/public/index.php
```

Should exist at: `public_html/api/public/index.php`

### Step 2: Create/Fix Main .htaccess (in public_html/)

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
    RewriteRule ^api/(.*)$ /api/public/index.php [L]

    # Handle React Router (Frontend) - only for non-API routes
    RewriteCond %{REQUEST_FILENAME} !-f
    RewriteCond %{REQUEST_FILENAME} !-d
    RewriteCond %{REQUEST_URI} !^/api
    RewriteRule . /index.html [L]
</IfModule>
HTEOF
```

### Step 3: Update Laravel Bootstrap Configuration

The issue is Laravel has `apiPrefix: 'api'` which creates double prefix. We need to remove it since we're already routing through `/api/`.

On server:
```bash
cd ~/domains/infspsb.com/public_html/api

# Backup current bootstrap file
cp bootstrap/app.php bootstrap/app.php.backup

# Update bootstrap/app.php to remove apiPrefix
```

We need to change `apiPrefix: 'api'` to remove the prefix since URL already has `/api/`.

### Step 4: Alternative Solution - Change Route Structure

Instead of removing prefix, we can update the routes to work with the current setup. But first, let's test if the routing works by accessing Laravel directly.

### Step 5: Test Direct Laravel Access

```bash
# Test if Laravel responds at all
curl https://infspsb.com/api/public/index.php

# Test API route directly through index.php
curl "https://infspsb.com/api/public/index.php/api/public/announcements"
```

## Quick Fix: Remove API Prefix from Laravel

The easiest fix is to remove the `apiPrefix` from Laravel since the URL already includes `/api/`:

In `bootstrap/app.php`, change:
```php
apiPrefix: 'api',
```

To:
```php
// apiPrefix: 'api',  // Removed - URL already has /api/ prefix
```

But we need to be careful - let me provide the exact commands to fix this.

