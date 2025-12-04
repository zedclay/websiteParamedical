# Frontend Deployment Steps for Hostinger

## Important: You DON'T Need npm on Hostinger Server

The frontend should be **built locally** on your computer, then only the built files should be uploaded to Hostinger.

## Step 1: Build Frontend Locally (On Your Mac)

On your local computer, run:

```bash
cd /Users/mac/Desktop/kourtichapp/siteweb/frontend

# Install dependencies (if not already done)
npm install

# Create/update .env file for production
cat > .env << 'ENVEOF'
VITE_API_URL=https://infspsb.com/api
ENVEOF

# Build for production
npm run build
```

This will create a `dist` folder with all the built files.

## Step 2: Check What's Currently on Server

On the Hostinger server, check if the `dist` folder has built files:

```bash
cd ~/domains/infspsb.com/public_html/frontend
ls -la dist/
```

If `dist` folder exists and has `index.html`, it's already built. You can skip Step 1.

## Step 3: Upload Built Files

**Option A: If dist folder is already on server with built files**
- The frontend might already be ready. Check if `dist/index.html` exists.

**Option B: Build locally and upload via File Manager**
1. Build locally (Step 1)
2. Upload the contents of `dist` folder to `public_html/` via Hostinger File Manager
3. Make sure `index.html` is in `public_html/`

## Step 4: Configure .htaccess

Make sure `.htaccess` in `public_html/` is configured to serve the React app correctly.

## Current Status Check

Run this on the server to check current status:

```bash
cd ~/domains/infspsb.com/public_html/frontend
ls -la dist/ | head -20
```

If you see `index.html`, `assets/` folder, etc., the frontend is already built!

