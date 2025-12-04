# Quick Start Guide

## 🚀 Getting Started in 5 Minutes

### Prerequisites Check
```bash
php --version  # Should be 8.2+
composer --version
node --version  # Should be 20+
npm --version
mysql --version  # Should be 8.0+
```

### Step 1: Backend Setup

```bash
cd backend

# Install dependencies
composer install

# Copy environment file
cp .env.example .env

# Generate app key
php artisan key:generate

# Edit .env and set database credentials
# DB_DATABASE=institut_db
# DB_USERNAME=root
# DB_PASSWORD=your_password

# Run migrations
php artisan migrate

# Seed database
php artisan db:seed

# Start server
php artisan serve
```

Backend will run on: http://localhost:8000

### Step 2: Frontend Setup

```bash
cd frontend

# Install dependencies
npm install

# Create .env file
echo "VITE_API_URL=http://localhost:8000/api" > .env

# Start development server
npm run dev
```

Frontend will run on: http://localhost:3000

### Step 3: Test Login

**Admin Login:**
- URL: http://localhost:3000/login
- Email: `admin@institut-paramedical-sba.dz`
- Password: `admin123`

**Student Login:**
- Email: `ahmed.benali@student.institut.dz`
- Password: `student123`

### Step 4: Access Dashboards

- **Admin Dashboard**: http://localhost:3000/admin/dashboard
- **Student Dashboard**: http://localhost:3000/student/dashboard

## 🐳 Docker Quick Start (Alternative)

```bash
# Start all services
docker-compose up -d

# Run migrations
docker-compose exec backend php artisan migrate

# Seed database
docker-compose exec backend php artisan db:seed

# View logs
docker-compose logs -f
```

## 📋 Default Credentials

### Admin
- Email: `admin@institut-paramedical-sba.dz`
- Password: `admin123`

### Students
- `ahmed.benali@student.institut.dz` / `student123`
- `fatima.zohra@student.institut.dz` / `student123`
- `mohamed.amine@student.institut.dz` / `student123`

## 🔧 Troubleshooting

### Backend Issues

**Migration errors:**
```bash
php artisan migrate:fresh
php artisan db:seed
```

**Permission errors:**
```bash
chmod -R 755 storage bootstrap/cache
```

**Port already in use:**
```bash
# Change port in .env or use:
php artisan serve --port=8001
```

### Frontend Issues

**Module not found:**
```bash
rm -rf node_modules package-lock.json
npm install
```

**API connection errors:**
- Check `VITE_API_URL` in `frontend/.env`
- Ensure backend is running on port 8000
- Check CORS settings in Laravel

## 📚 Next Steps

1. **Replace Placeholder Data**: Update seeders with actual institute data
2. **Complete Frontend Pages**: Implement full functionality for all pages
3. **Add File Upload**: Test file upload functionality in admin dashboard
4. **Configure Email**: Set up email service for password resets
5. **Deploy**: Follow deployment guide in README.md

## 🆘 Need Help?

- Check `README.md` for detailed documentation
- Review `IMPLEMENTATION_SUMMARY.md` for project status
- See `execute_prompt.md` for complete specification

---

**Happy Coding! 🎉**

