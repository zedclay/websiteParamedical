# Fix Cache/Storage Path Issue

## The Problem
Laravel logs show: "Please provide a valid cache path."
This means Laravel can't write to cache directories.

## The Fix

Run these commands to fix storage and cache permissions:

```bash
cd ~/domains/infspsb.com/public_html/api

# Create storage directories if they don't exist
mkdir -p storage/framework/cache/data
mkdir -p storage/framework/sessions
mkdir -p storage/framework/views
mkdir -p storage/logs
mkdir -p bootstrap/cache

# Set correct permissions
chmod -R 775 storage
chmod -R 775 bootstrap/cache

# Set ownership (if needed)
chown -R u355260817:o201158827 storage bootstrap/cache

# Clear all caches
php artisan cache:clear
php artisan config:clear
php artisan route:clear
php artisan view:clear

# Test again
curl https://infspsb.com/api/public/announcements
```

This should fix the cache path error and allow Laravel to work properly.

