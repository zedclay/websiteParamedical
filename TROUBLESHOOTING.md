# Troubleshooting Guide

## Frontend Not Loading

### Issue: Can't open http://localhost:5173

**Solutions:**

1. **Check if Vite dev server is running:**
   ```bash
   cd frontend
   npm run dev
   ```

2. **Check if port 5173 is already in use:**
   ```bash
   lsof -ti:5173
   # If a process is found, kill it:
   kill -9 <PID>
   ```

3. **Clear browser cache and try again**

4. **Check browser console for errors:**
   - Open Developer Tools (F12)
   - Check Console tab for errors
   - Check Network tab for failed requests

### CSS Nesting Warnings

The warnings about CSS nesting from Swiper are **non-blocking**. They're just warnings and won't prevent the app from running. The app should still work fine.

If you want to suppress them, you can:
- Ignore them (they don't affect functionality)
- Or configure PostCSS nesting plugin (already done)

## Backend API Issues

### Issue: API requests failing

**Solutions:**

1. **Check if Laravel backend is running:**
   ```bash
   cd backend
   php artisan serve
   ```
   Should be running on http://localhost:8000

2. **Check CORS configuration:**
   - Backend CORS is configured in `backend/config/cors.php`
   - Frontend proxy is configured in `frontend/vite.config.js`

3. **Test API directly:**
   ```bash
   curl http://localhost:8000/api/public/filieres
   ```

4. **Clear Laravel cache:**
   ```bash
   cd backend
   php artisan config:clear
   php artisan cache:clear
   php artisan route:clear
   ```

## Common Errors

### "Cannot GET /"
- Make sure you're accessing http://localhost:5173 (not 8000)
- Frontend runs on 5173, backend on 8000

### "Network Error" or CORS errors
- Check that backend is running
- Check CORS configuration
- Try accessing API directly: http://localhost:8000/api/public/filieres

### "Module not found" errors
- Run `npm install` in frontend directory
- Run `composer install` in backend directory

### Database errors
- Make sure MySQL/PostgreSQL is running
- Check `.env` file configuration
- Run migrations: `php artisan migrate`

## Quick Fixes

1. **Restart everything:**
   ```bash
   # Kill all processes
   pkill -f "php artisan serve"
   pkill -f "vite"
   
   # Restart backend
   cd backend && php artisan serve &
   
   # Restart frontend
   cd frontend && npm run dev &
   ```

2. **Clear all caches:**
   ```bash
   cd backend
   php artisan config:clear
   php artisan cache:clear
   php artisan route:clear
   php artisan view:clear
   ```

3. **Reinstall dependencies:**
   ```bash
   # Frontend
   cd frontend
   rm -rf node_modules package-lock.json
   npm install
   
   # Backend
   cd backend
   rm -rf vendor composer.lock
   composer install
   ```

## Still Having Issues?

1. Check browser console for specific errors
2. Check Laravel logs: `backend/storage/logs/laravel.log`
3. Check Vite terminal output for errors
4. Verify all environment variables are set correctly

