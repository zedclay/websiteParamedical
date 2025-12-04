# Fix Routing Properly

## The Issue

Routes show: `api/public/announcements` (Laravel expects `/api/public/announcements`)
But .htaccess routes to: `api/public/index.php/public/announcements` (missing `/api/`)

## The Solution

Since routes show `api/public/announcements`, Laravel still has the apiPrefix active. We need to pass the full path with `/api/` to Laravel.

### Option 1: Keep apiPrefix and Fix .htaccess

```bash
cd ~/domains/infspsb.com/public_html

cat > .htaccess << 'HTEOF'
<IfModule mod_rewrite.c>
    RewriteEngine On
    RewriteBase /

    # Route /api/* requests to Laravel (preserve full /api/ path)
    RewriteCond %{REQUEST_URI} ^/api
    RewriteCond %{REQUEST_FILENAME} !-f
    RewriteCond %{REQUEST_FILENAME} !-d
    RewriteRule ^api/(.*)$ api/public/index.php/api/$1 [L,QSA]

    # Handle React Router (Frontend)
    RewriteCond %{REQUEST_FILENAME} !-f
    RewriteCond %{REQUEST_FILENAME} !-d
    RewriteCond %{REQUEST_URI} !^/api
    RewriteRule . /index.html [L]
</IfModule>
HTEOF
```

### Option 2: Remove apiPrefix Completely

Check if the sed command actually commented out the apiPrefix:

```bash
cd ~/domains/infspsb.com/public_html/api
grep -A2 -B2 "apiPrefix" bootstrap/app.php
```

If it's still there (even commented), we need to remove it properly. Then routes will be just `/public/announcements` and we can use the simpler .htaccess.

