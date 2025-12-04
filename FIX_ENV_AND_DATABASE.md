# 🔧 Fix .env and Database Issues

## Problem 1: .env File Missing

The `.env` file exists but might be hidden or lost. Let's recreate it.

## Problem 2: Database Tables Not Created

Only `migrations` table exists, but other tables weren't created.

## Solution Steps

### Step 1: Check if .env exists (might be hidden)

```bash
cd ~/domains/infspsb.com/public_html/api

# Check hidden files
ls -la | grep "\.env"

# Or check directly
cat .env 2>/dev/null || echo ".env file not found"
```

### Step 2: Create .env File

If `.env` doesn't exist, create it:

```bash
cd ~/domains/infspsb.com/public_html/api

# Copy from .env.example if it exists
cp .env.example .env

# Or create new one
cat > .env << 'ENVFILE'
APP_NAME="Institut Paramédical Sidi Bel Abbès"
APP_ENV=production
APP_KEY=
APP_DEBUG=false
APP_URL=https://infspsb.com

LOG_CHANNEL=stack
LOG_LEVEL=error

DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=u355260817_institut_db
DB_USERNAME=u355260817_institut_db
DB_PASSWORD=GodGod1998@@

BROADCAST_DRIVER=log
CACHE_DRIVER=file
FILESYSTEM_DISK=local
QUEUE_CONNECTION=sync
SESSION_DRIVER=file
SESSION_LIFETIME=120

MAIL_MAILER=smtp
MAIL_HOST=smtp.hostinger.com
MAIL_PORT=587
MAIL_USERNAME=noreply@infspsb.com
MAIL_PASSWORD=
MAIL_ENCRYPTION=tls
MAIL_FROM_ADDRESS=noreply@infspsb.com
MAIL_FROM_NAME="${APP_NAME}"
ENVFILE

# Generate app key
php artisan key:generate
```

### Step 3: Fix Database - Reset Migrations

The migrations table shows migrations as "Ran" but tables don't exist. Reset:

```bash
cd ~/domains/infspsb.com/public_html/api

# Option 1: Fresh migration (drop all and recreate)
php artisan migrate:fresh --force

# Option 2: If that doesn't work, manually reset
mysql -u u355260817_institut_db -p u355260817_institut_db
```

In MySQL:
```sql
DROP TABLE IF EXISTS migrations;
exit
```

Then:
```bash
php artisan migrate --force
php artisan db:seed --force
```

### Step 4: Verify Tables Created

```bash
mysql -u u355260817_institut_db -p u355260817_institut_db
```

Enter password: `GodGod1998@@`

Run:
```sql
SHOW TABLES;
SELECT COUNT(*) FROM users;
SELECT COUNT(*) FROM filieres;
SELECT COUNT(*) FROM announcements;
exit
```

## Complete Fix Sequence

Run these commands in order:

```bash
cd ~/domains/infspsb.com/public_html/api

# 1. Check/create .env
ls -la .env || echo "Creating .env file..."
# (Create .env using File Manager or commands above)

# 2. Generate app key
php artisan key:generate

# 3. Clear cache
php artisan config:clear

# 4. Reset and run migrations
php artisan migrate:fresh --force

# 5. Seed database
php artisan db:seed --force

# 6. Verify
mysql -u u355260817_institut_db -p u355260817_institut_db
# SHOW TABLES;
# exit
```

