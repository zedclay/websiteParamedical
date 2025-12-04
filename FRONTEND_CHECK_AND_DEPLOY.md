# Frontend Check and Deployment Guide

## Step 1: Check if Frontend is Already Built

On the server, run:

```bash
cd ~/domains/infspsb.com/public_html/frontend

# Check if dist folder exists and has files
ls -la dist/

# Check if index.html exists
test -f dist/index.html && echo "✅ Frontend is BUILT" || echo "❌ Frontend needs to be built"

# See what files are in dist
find dist -type f | head -10
```

## Step 2A: If Frontend is Already Built ✅

If `dist/index.html` exists, the frontend is built! You just need to:

1. **Move dist files to public_html root:**
```bash
cd ~/domains/infspsb.com/public_html
cp -r frontend/dist/* .
```

2. **Create/Update .htaccess in public_html:**
```bash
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

## Step 2B: If Frontend is NOT Built ❌

Build it **locally on your Mac**, then upload:

### On Your Local Mac:

```bash
cd /Users/mac/Desktop/kourtichapp/siteweb/frontend

# Install dependencies (if not already)
npm install

# Create production .env file
cat > .env << 'ENVEOF'
VITE_API_URL=https://infspsb.com/api
ENVEOF

# Build for production
npm run build
```

This creates a `dist` folder.

### Upload to Hostinger:

1. **Via File Manager:**
   - Go to Hostinger File Manager
   - Navigate to `domains/infspsb.com/public_html/`
   - Upload all files from `frontend/dist/` folder
   - Make sure `index.html` is in `public_html/` root

2. **Via SSH (if you have rsync/scp):**
   ```bash
   # From your Mac
   cd /Users/mac/Desktop/kourtichapp/siteweb/frontend
   scp -P 65002 -r dist/* u355260817@82.112.243.138:~/domains/infspsb.com/public_html/
   ```

## Step 3: Verify Frontend is Working

After deployment, test:

```bash
# Check if frontend loads
curl -I https://infspsb.com/

# Should return 200 OK
```

Or visit in browser: `https://infspsb.com/`

## Step 4: Verify API Connection

Check if frontend can connect to backend:

1. Open browser console (F12)
2. Visit `https://infspsb.com/`
3. Check for errors about API connection
4. Test if data loads (filieres, announcements, etc.)

## Troubleshooting

### Frontend shows blank page:
- Check browser console for errors
- Verify `index.html` is in `public_html/`
- Check `.htaccess` is configured correctly

### API calls failing:
- Verify API URL in frontend `.env` is `https://infspsb.com/api`
- Check CORS settings in Laravel
- Test API endpoints directly with curl

### 404 errors on routes:
- Ensure `.htaccess` rewrites are working
- Verify React Router is configured correctly

