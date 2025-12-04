# Backend Verification Guide

## Step 1: Verify Database Tables Were Created

Run on the server:

```bash
cd ~/domains/infspsb.com/public_html/api

# Check if migrations table shows all migrations ran
php artisan migrate:status

# Or check database directly
mysql -u u355260817_institut_db -p u355260817_institut_db
```

Then in MySQL:
```sql
SHOW TABLES;
SELECT COUNT(*) as total_users FROM users;
SELECT COUNT(*) as total_filieres FROM filieres;
SELECT COUNT(*) as total_announcements FROM announcements;
exit
```

## Step 2: Test API Endpoints

### Test 1: Public API (No Auth Required)

```bash
# Test public filières endpoint
curl https://infspsb.com/api/public/filieres

# Test public announcements
curl https://infspsb.com/api/public/announcements

# Test public specialities
curl https://infspsb.com/api/public/specialities
```

### Test 2: Check API Health

```bash
# Check if API responds
curl -I https://infspsb.com/api/public/filieres
```

You should get HTTP 200 OK response.

## Step 3: Verify Seeded Data

Check if database has data:

```bash
mysql -u u355260817_institut_db -p u355260817_institut_db
```

Then:
```sql
SELECT id, name, email, role FROM users LIMIT 5;
SELECT id, title FROM announcements LIMIT 5;
SELECT id, name FROM filieres LIMIT 5;
exit
```

## Step 4: Test Admin Login (Optional)

Try logging in via API:

```bash
curl -X POST https://infspsb.com/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"admin@infspsb.com","password":"your_admin_password"}'
```

## Expected Results:

✅ **All Good If:**
- All tables exist
- Seeded data is present (users, announcements, filieres)
- API endpoints return JSON data
- No errors in responses

❌ **Issues If:**
- Tables missing
- Empty database (no seeded data)
- 500 errors from API
- Connection errors

