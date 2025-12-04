# Debug Routing Issue - Check Laravel Logs

The route `/api/public/index.php/api/public/announcements` works, but `/api/public/announcements` doesn't.

Let's check Laravel logs to see what's happening:

## Step 1: Check Laravel Logs

```bash
cd ~/domains/infspsb.com/public_html/api
tail -50 storage/logs/laravel.log
```

This will show what errors Laravel is encountering.

## Step 2: Test Direct Access to index.php with Path

```bash
# Test what Laravel receives when accessing through .htaccess
curl -v "https://infspsb.com/api/public/announcements" 2>&1 | grep -i "location\|path\|http"

# Compare with working URL
curl -v "https://infspsb.com/api/public/index.php/api/public/announcements" 2>&1 | head -30
```

## Step 3: Check What Path Laravel Actually Receives

The issue might be in how Laravel receives the REQUEST_URI. Let's test directly:

```bash
cd ~/domains/infspsb.com/public_html/api

# Create a test route to see what Laravel receives
php artisan tinker
```

Then in tinker:
```php
Route::get('/test-route', function() {
    return [
        'request_uri' => $_SERVER['REQUEST_URI'] ?? 'not set',
        'path_info' => $_SERVER['PATH_INFO'] ?? 'not set',
        'script_name' => $_SERVER['SCRIPT_NAME'] ?? 'not set',
    ];
});
```

Actually, let's try a simpler approach - check if the .htaccess is even being read by Apache.

