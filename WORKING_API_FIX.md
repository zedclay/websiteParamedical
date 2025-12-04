# Working API - Fix URL Routing

## ✅ Great News!
Laravel IS working! When you access:
```
https://infspsb.com/api/public/index.php/api/public/announcements
```
It returns JSON successfully!

## The Problem
We need `/api/public/announcements` to work (without the full index.php path).

The issue is Laravel has `apiPrefix: 'api'` which creates double prefix. Since your URL already has `/api/`, we need to remove it.

## The Fix

### Step 1: Remove apiPrefix from Laravel (Since URL already has /api/)

```bash
cd ~/domains/infspsb.com/public_html/api

# Backup bootstrap file (already done)
# Now edit it to remove apiPrefix

cat > bootstrap/app.php << 'PHPEOF'
<?php

use Illuminate\Foundation\Application;
use Illuminate\Foundation\Configuration\Exceptions;
use Illuminate\Foundation\Configuration\Middleware;

return Application::configure(basePath: dirname(__DIR__))
    ->withRouting(
        web: __DIR__.'/../routes/web.php',
        api: __DIR__.'/../routes/api.php',
        commands: __DIR__.'/../routes/console.php',
        health: '/up',
        // apiPrefix: 'api',  // REMOVED - URL already has /api/ prefix
    )
    ->withMiddleware(function (Middleware $middleware): void {
        $middleware->alias([
            'admin' => \App\Http\Middleware\EnsureUserIsAdmin::class,
            'student' => \App\Http\Middleware\EnsureUserIsStudent::class,
        ]);

        // Enable CORS for API routes
        $middleware->api(prepend: [
            \Illuminate\Http\Middleware\HandleCors::class,
        ]);
    })
    ->withExceptions(function (Exceptions $exceptions): void {
        // Handle authentication exceptions for API routes
        $exceptions->render(function (\Illuminate\Auth\AuthenticationException $e, \Illuminate\Http\Request $request) {
            if ($request->is('api/*') || $request->expectsJson()) {
                return response()->json([
                    'success' => false,
                    'error' => [
                        'code' => 'UNAUTHENTICATED',
                        'message' => 'Unauthenticated. Please log in.',
                    ],
                ], 401);
            }
        });

        // Handle route not found exceptions
        $exceptions->render(function (\Symfony\Component\Routing\Exception\RouteNotFoundException $e, \Illuminate\Http\Request $request) {
            if ($request->is('api/*') || $request->expectsJson()) {
                return response()->json([
                    'success' => false,
                    'error' => [
                        'code' => 'ROUTE_NOT_FOUND',
                        'message' => 'Route not found.',
                    ],
                ], 404);
            }
        });
    })->create();
PHPEOF
```

### Step 2: Fix .htaccess Routing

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

### Step 3: Clear Laravel Cache

```bash
cd ~/domains/infspsb.com/public_html/api
php artisan config:clear
php artisan route:clear
php artisan cache:clear
```

### Step 4: Test

```bash
curl https://infspsb.com/api/public/announcements
```

Should now return JSON directly!

