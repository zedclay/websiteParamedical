# 🔐 SSH Commands for Hostinger Deployment

## Your SSH Details:
- **IP**: `82.112.243.138`
- **Port**: `65002`
- **Username**: `u355260817`

---

## Step 1: Connect to SSH

### On Windows (PowerShell or Command Prompt):
```bash
ssh u355260817@82.112.243.138 -p 65002
```

### On Mac/Linux (Terminal):
```bash
ssh u355260817@82.112.243.138 -p 65002
```

**Note:** When prompted, enter your SSH password (set in Hostinger hPanel → SSH Access)

---

## Step 2: Navigate to Backend Directory

Once connected, run:
```bash
cd public_html/api
```

---

## Step 3: Complete Laravel Setup Commands

Run these commands **one by one**:

### 3.1 Generate Application Key
```bash
php artisan key:generate
```
**Expected output:** `Application key set successfully.`

### 3.2 Set File Permissions
```bash
chmod -R 755 storage
chmod -R 755 bootstrap/cache
```

### 3.3 Run Database Migrations
```bash
php artisan migrate --force
```
**Expected output:** Shows migration progress and "Migration completed successfully"

### 3.4 Seed Database (Add Sample Data)
```bash
php artisan db:seed --force
```
**Expected output:** Shows seeding progress and "Database seeding completed"

### 3.5 Create Storage Link
```bash
php artisan storage:link
```
**Expected output:** `The [public_html/storage] link has been connected to [public_html/api/storage/app/public].`

### 3.6 Optimize Laravel (Cache Everything)
```bash
php artisan config:cache
php artisan route:cache
php artisan view:cache
```

---

## Step 4: Verify Everything Works

### Check Laravel Version
```bash
php artisan --version
```

### Check Database Connection
```bash
php artisan tinker
```
Then type:
```php
DB::connection()->getPdo();
```
If successful, you'll see: `PDO Object`
Type `exit` to leave tinker.

### Check Routes
```bash
php artisan route:list
```

---

## Complete Command Sequence (Copy & Paste)

**Copy all these commands and run them one by one:**

```bash
# Navigate to backend
cd public_html/api

# Generate app key
php artisan key:generate

# Set permissions
chmod -R 755 storage
chmod -R 755 bootstrap/cache

# Run migrations
php artisan migrate --force

# Seed database
php artisan db:seed --force

# Create storage link
php artisan storage:link

# Optimize
php artisan config:cache
php artisan route:cache
php artisan view:cache

# Verify
php artisan --version
```

---

## Troubleshooting

### If "command not found" error:
```bash
# Check PHP version
php -v

# Check if composer is installed
composer --version

# Check current directory
pwd

# List files to verify you're in the right place
ls -la
```

### If Permission Denied:
```bash
# Check current user
whoami

# Check file ownership
ls -la storage
ls -la bootstrap/cache
```

### If Database Connection Error:
1. Verify `.env` file exists: `cat .env | grep DB_`
2. Check database credentials are correct
3. Test connection: `php artisan tinker` then `DB::connection()->getPdo();`

### If Migration Fails:
```bash
# Clear cache first
php artisan config:clear
php artisan cache:clear

# Try again
php artisan migrate --force
```

---

## Quick Reference

### Clear All Caches
```bash
php artisan config:clear
php artisan route:clear
php artisan view:clear
php artisan cache:clear
```

### Re-run Migrations (Fresh Start)
```bash
php artisan migrate:fresh --force
php artisan db:seed --force
```

### Check Logs
```bash
tail -f storage/logs/laravel.log
```

### Exit SSH
```bash
exit
```

---

## After Running Commands

1. ✅ Verify `.env` file has `APP_KEY` generated
2. ✅ Check database tables were created
3. ✅ Verify storage link exists
4. ✅ Test your website: `https://yourdomain.com`
5. ✅ Test API: `https://yourdomain.com/api/public/filieres`

---

**Need Help?** If any command fails, check the error message and verify:
- You're in the correct directory (`public_html/api`)
- `.env` file exists and is configured correctly
- Database credentials are correct
- File permissions are set properly

