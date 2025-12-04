# 📋 Hostinger Files Checklist

## Current Status
You've uploaded files, but some might be missing. Let's verify what's on the server.

## Required Files/Folders for Laravel Backend

### ✅ Must Have (Critical):

```
api/
├── .env                    ✅ (You created this)
├── .env.example           ⚠️ (Good to have)
├── artisan                ✅ (Exists)
├── composer.json          ✅ (Exists)
├── composer.lock          ✅ (Exists)
├── app/                   ✅ (Exists)
│   ├── Http/
│   │   ├── Controllers/   ✅ (Must have all controllers)
│   │   └── Middleware/    ✅ (Must have middleware)
│   └── Models/            ✅ (Must have all models)
├── bootstrap/             ✅ (Exists)
│   └── app.php           ✅ (Critical!)
├── config/                ✅ (Exists - all config files)
├── database/              ✅ (Exists)
│   ├── migrations/        ✅ (14 files)
│   └── seeders/          ✅ (All seeders)
├── routes/                ✅ (Exists - api.php, web.php, console.php)
├── storage/               ✅ (Exists)
│   ├── app/
│   ├── framework/
│   └── logs/
├── vendor/                ✅ (Exists - from composer install)
└── public/                ✅ (Exists)
    └── index.php         ✅ (Critical!)
```

### ⚠️ Important (Should Have):

```
api/
├── resources/             ❓ (Check if exists)
│   ├── css/
│   ├── js/
│   └── views/
├── tests/                 ❓ (Optional but good)
└── vite.config.js         ❓ (Check if exists)
```

## Commands to Check What's Missing

Run these on your server:

```bash
cd ~/domains/infspsb.com/public_html/api

# Check critical files
ls -la .env
ls -la artisan
ls -la composer.json

# Check folders
ls -la app/Http/Controllers/ | wc -l
ls -la app/Models/ | wc -l
ls -la database/migrations/ | wc -l
ls -la database/seeders/ | wc -l
ls -la routes/
ls -la bootstrap/
ls -la public/
ls -la storage/

# Check if resources exists
ls -la resources/ 2>/dev/null || echo "Resources folder MISSING"

# Check if tests exists
ls -la tests/ 2>/dev/null || echo "Tests folder MISSING"

# Count total files
find . -type f | wc -l
```

## What Might Be Missing

Based on your `ls` output, you might be missing:

1. **resources/** folder - Contains views, CSS, JS
2. **tests/** folder - Test files (optional)
3. **vite.config.js** - Vite configuration
4. **.env.example** - Example env file

## Files to Verify Are Present

### Controllers (Must Have):
- `app/Http/Controllers/Api/AuthController.php`
- `app/Http/Controllers/Api/Admin/*` (all admin controllers)
- `app/Http/Controllers/Api/Student/*` (all student controllers)
- `app/Http/Controllers/Api/Public/*` (all public controllers)

### Middleware (Must Have):
- `app/Http/Middleware/EnsureUserIsAdmin.php`
- `app/Http/Middleware/EnsureUserIsStudent.php`

### Models (Must Have):
- `app/Models/User.php`
- `app/Models/Filiere.php`
- `app/Models/Speciality.php`
- `app/Models/Module.php`
- `app/Models/Note.php`
- `app/Models/Announcement.php`
- etc.

## Quick Verification Script

Run this to check what's missing:

```bash
cd ~/domains/infspsb.com/public_html/api

echo "=== Checking Critical Files ==="
test -f .env && echo "✓ .env exists" || echo "✗ .env MISSING"
test -f artisan && echo "✓ artisan exists" || echo "✗ artisan MISSING"
test -f composer.json && echo "✓ composer.json exists" || echo "✗ composer.json MISSING"
test -f bootstrap/app.php && echo "✓ bootstrap/app.php exists" || echo "✗ bootstrap/app.php MISSING"
test -f public/index.php && echo "✓ public/index.php exists" || echo "✗ public/index.php MISSING"

echo ""
echo "=== Checking Folders ==="
test -d app && echo "✓ app/ exists" || echo "✗ app/ MISSING"
test -d routes && echo "✓ routes/ exists" || echo "✗ routes/ MISSING"
test -d database && echo "✓ database/ exists" || echo "✗ database/ MISSING"
test -d storage && echo "✓ storage/ exists" || echo "✗ storage/ MISSING"
test -d vendor && echo "✓ vendor/ exists" || echo "✗ vendor/ MISSING"
test -d resources && echo "✓ resources/ exists" || echo "✗ resources/ MISSING (optional)"
test -d tests && echo "✓ tests/ exists" || echo "✗ tests/ MISSING (optional)"

echo ""
echo "=== Checking Route Files ==="
test -f routes/api.php && echo "✓ routes/api.php exists" || echo "✗ routes/api.php MISSING"
test -f routes/web.php && echo "✓ routes/web.php exists" || echo "✗ routes/web.php MISSING"
test -f routes/console.php && echo "✓ routes/console.php exists" || echo "✗ routes/console.php MISSING"

echo ""
echo "=== Checking Migrations ==="
MIGRATION_COUNT=$(ls -1 database/migrations/*.php 2>/dev/null | wc -l)
echo "Migration files: $MIGRATION_COUNT (should be 14)"
```

## If Files Are Missing

1. **Upload via File Manager:**
   - Go to Hostinger File Manager
   - Navigate to `domains/infspsb.com/public_html/api/`
   - Upload missing files/folders from your local `backend/` folder

2. **Or re-upload entire backend folder:**
   - Delete current `api` folder contents (keep .env!)
   - Upload fresh copy of all backend files
   - Recreate .env file

## Priority Order

1. **Critical:** app/, routes/, bootstrap/, public/, database/, storage/
2. **Important:** config/, vendor/ (from composer install)
3. **Optional:** resources/, tests/

