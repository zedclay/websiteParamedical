# Quick Test Commands - Run These Now!

## 🔍 Test Backend (Run on Hostinger Server)

```bash
# 1. Check database tables and data
cd ~/domains/infspsb.com/public_html/api
mysql -u u355260817_institut_db -p u355260817_institut_db
# Enter password: GodGod1998@@
# Then run:
SHOW TABLES;
SELECT COUNT(*) FROM users;
SELECT COUNT(*) FROM announcements;
SELECT COUNT(*) FROM filieres;
exit

# 2. Test API endpoints
curl https://infspsb.com/api/public/filieres
curl https://infspsb.com/api/public/announcements

# 3. Check if API responds
curl -I https://infspsb.com/api/public/filieres
```

---

## 🎨 Check Frontend Status (Run on Hostinger Server)

```bash
# Check if frontend is built
cd ~/domains/infspsb.com/public_html/frontend
ls -la dist/index.html

# If file exists: ✅ Frontend is built!
# If file doesn't exist: ❌ Need to build it locally
```

---

## 📋 Quick Actions Based on Results

### If Backend API Works ✅:
- API returns JSON data
- No 500 errors
- You're good! Move to frontend.

### If Backend API Fails ❌:
- Check Laravel logs: `tail -50 ~/domains/infspsb.com/public_html/api/storage/logs/laravel.log`
- Verify database connection
- Check `.env` file configuration

### If Frontend is Built ✅:
- Files are in `dist/` folder
- Copy to `public_html/` root
- Configure `.htaccess`

### If Frontend is NOT Built ❌:
- Build locally on your Mac
- Upload `dist` folder to server

