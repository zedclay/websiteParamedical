# 🏥 Institut Paramédical Sidi Bel Abbès - Website

A comprehensive web application for the Institut Paramédical de Sidi Bel Abbès (INFSPM SBA) built with React and Laravel.

## 📋 Table of Contents

- [Features](#features)
- [Tech Stack](#tech-stack)
- [Installation](#installation)
- [Configuration](#configuration)
- [Usage](#usage)
- [API Documentation](#api-documentation)
- [Project Structure](#project-structure)
- [Deployment](#deployment)
- [Contributing](#contributing)

## ✨ Features

### Public Website
- **Home Page** with animated hero slider (Swiper.js)
- **About Page** with institute information
- **Filières Page** listing all programs
- **Spécialités Page** organized by filière
- **Modules Page** with detailed course information
- **Contact Page** with form and map integration
- **Multilingual Support** (French/Arabic) with RTL support

### Admin Dashboard
- **Student Management**: Create, edit, deactivate student accounts
- **Notes Management**: Upload PDF/images, assign to students/modules
- **Content Management**: Manage filières, spécialités, établissements, modules
- **Announcements**: Create and publish announcements
- **Analytics**: View download statistics and student activity

### Student Portal
- **Login Only** (NO public registration)
- **Dashboard**: View announcements and enrolled modules
- **Notes**: View, preview, and download assigned notes
- **Profile Management**: Update profile and change password

## 🛠️ Tech Stack

### Frontend
- **React** 18+ with Vite
- **Tailwind CSS** for styling
- **React Router** v6 for routing
- **Axios** for API calls
- **Framer Motion** for animations
- **Swiper.js** for hero slider
- **React Icons** for icons

### Backend
- **Laravel** 12+ (PHP 8.2+)
- **MySQL** database
- **Laravel Sanctum** for API authentication
- **File Storage** with signed URLs

## 📦 Installation

### Prerequisites
- PHP 8.2+
- Composer
- Node.js 20+
- MySQL 8.0+
- Docker (optional)

### Backend Setup

1. Navigate to backend directory:
```bash
cd backend
```

2. Install dependencies:
```bash
composer install
```

3. Copy environment file:
```bash
cp .env.example .env
```

4. Generate application key:
```bash
php artisan key:generate
```

5. Configure database in `.env`:
```env
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=institut_db
DB_USERNAME=your_username
DB_PASSWORD=your_password
```

6. Run migrations:
```bash
php artisan migrate
```

7. Seed database:
```bash
php artisan db:seed
```

8. Start development server:
```bash
php artisan serve
```

### Frontend Setup

1. Navigate to frontend directory:
```bash
cd frontend
```

2. Install dependencies:
```bash
npm install
```

3. Create `.env` file:
```env
VITE_API_URL=http://localhost:8000/api
```

4. Start development server:
```bash
npm run dev
```

### Docker Setup (Optional)

1. Start all services:
```bash
docker-compose up -d
```

2. Run migrations:
```bash
docker-compose exec backend php artisan migrate
docker-compose exec backend php artisan db:seed
```

## ⚙️ Configuration

### Environment Variables

#### Backend (.env)
```env
APP_NAME="Institut Paramédical Sidi Bel Abbès"
APP_ENV=local
APP_KEY=base64:...
APP_DEBUG=true
APP_URL=http://localhost:8000

DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=institut_db
DB_USERNAME=...
DB_PASSWORD=...

FILESYSTEM_DISK=local
```

#### Frontend (.env)
```env
VITE_API_URL=http://localhost:8000/api
```

## 🚀 Usage

### Default Credentials

**Admin:**
- Email: `admin@institut-paramedical-sba.dz`
- Password: `admin123`

**Student:**
- Email: `ahmed.benali@student.institut.dz`
- Password: `student123`

### Access Points

- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:8000/api
- **Admin Dashboard**: http://localhost:3000/admin/dashboard
- **Student Portal**: http://localhost:3000/student/dashboard

## 📚 API Documentation

### Authentication Endpoints

- `POST /api/auth/login` - Login (returns token)
- `POST /api/auth/logout` - Logout
- `GET /api/auth/me` - Get current user
- `POST /api/auth/forgot-password` - Request password reset
- `POST /api/auth/reset-password` - Reset password

### Public Endpoints

- `GET /api/public/filieres` - List all filières
- `GET /api/public/specialites` - List spécialités
- `GET /api/public/modules` - List modules
- `GET /api/public/announcements` - List announcements

### Student Endpoints (Requires Auth)

- `GET /api/student/dashboard` - Dashboard data
- `GET /api/student/notes` - List assigned notes
- `GET /api/student/notes/{id}/download` - Download note

### Admin Endpoints (Requires Admin Auth)

- `GET /api/admin/dashboard` - Admin dashboard stats
- `POST /api/admin/students` - Create student
- `POST /api/admin/notes` - Upload note
- `GET /api/admin/notes` - List all notes

See `execute_prompt.md` for complete API documentation.

## 📁 Project Structure

```
siteweb/
├── backend/                 # Laravel backend
│   ├── app/
│   │   ├── Http/
│   │   │   └── Controllers/
│   │   │       └── Api/
│   │   ├── Models/
│   │   └── ...
│   ├── database/
│   │   ├── migrations/
│   │   └── seeders/
│   └── routes/
│       └── api.php
├── frontend/                # React frontend
│   ├── src/
│   │   ├── components/
│   │   ├── pages/
│   │   ├── contexts/
│   │   └── ...
│   └── package.json
└── docker-compose.yml
```

## 🚢 Deployment

### Production Checklist

- [ ] Set `APP_ENV=production` and `APP_DEBUG=false`
- [ ] Configure database credentials
- [ ] Set up SSL certificate (HTTPS)
- [ ] Configure file storage (S3 or local)
- [ ] Set up email service
- [ ] Run migrations: `php artisan migrate --force`
- [ ] Seed database: `php artisan db:seed --force`
- [ ] Build frontend: `npm run build`
- [ ] Configure web server (Nginx/Apache)
- [ ] Set up queue workers (if using queues)
- [ ] Configure scheduled tasks (cron)

## 📝 Notes

- **NO PUBLIC REGISTRATION**: Students cannot self-register. Only admins can create student accounts.
- **File Security**: All file downloads use signed URLs with expiration.
- **Multilingual**: Supports French and Arabic with RTL layout.

## 📄 License

This project is proprietary software for Institut Paramédical Sidi Bel Abbès.

## 👥 Contributing

This is a private project. For contributions, please contact the project maintainers.

---

**Built with ❤️ for Institut Paramédical Sidi Bel Abbès**

