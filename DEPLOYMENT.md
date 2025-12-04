# Deployment Guide

## Production Deployment Checklist

### Pre-Deployment

- [ ] All tests passing
- [ ] Environment variables configured
- [ ] Database backup created
- [ ] SSL certificate obtained
- [ ] Domain DNS configured

### Backend Deployment

1. **Server Setup**
   ```bash
   # Install PHP 8.2+, Composer, MySQL, Nginx
   sudo apt update
   sudo apt install php8.2-fpm php8.2-mysql php8.2-mbstring php8.2-xml composer mysql-server nginx
   ```

2. **Clone Repository**
   ```bash
   git clone <repository-url>
   cd siteweb/backend
   ```

3. **Install Dependencies**
   ```bash
   composer install --optimize-autoloader --no-dev
   ```

4. **Configure Environment**
   ```bash
   cp .env.example .env
   php artisan key:generate
   # Edit .env with production values
   ```

5. **Database Setup**
   ```bash
   php artisan migrate --force
   php artisan db:seed --force
   ```

6. **Storage Setup**
   ```bash
   php artisan storage:link
   chmod -R 755 storage bootstrap/cache
   chown -R www-data:www-data storage bootstrap/cache
   ```

7. **Optimize**
   ```bash
   php artisan config:cache
   php artisan route:cache
   php artisan view:cache
   ```

### Frontend Deployment

1. **Build for Production**
   ```bash
   cd frontend
   npm install
   npm run build
   ```

2. **Serve Static Files**
   - Copy `dist` folder to web server
   - Configure Nginx to serve static files
   - Set up reverse proxy for API calls

### Nginx Configuration

```nginx
server {
    listen 80;
    server_name yourdomain.com;
    return 301 https://$server_name$request_uri;
}

server {
    listen 443 ssl http2;
    server_name yourdomain.com;
    
    ssl_certificate /path/to/cert.pem;
    ssl_certificate_key /path/to/key.pem;
    
    root /var/www/siteweb/frontend/dist;
    index index.html;
    
    # Frontend
    location / {
        try_files $uri $uri/ /index.html;
    }
    
    # Backend API
    location /api {
        proxy_pass http://127.0.0.1:8000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
    
    # File uploads
    client_max_body_size 50M;
}
```

### Post-Deployment

- [ ] Test all functionality
- [ ] Verify SSL certificate
- [ ] Set up monitoring
- [ ] Configure backups
- [ ] Set up log rotation
- [ ] Configure queue workers (if using)
- [ ] Set up scheduled tasks (cron)

## Environment Variables

### Production .env
```env
APP_ENV=production
APP_DEBUG=false
APP_URL=https://yourdomain.com

DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_DATABASE=institut_db
DB_USERNAME=...
DB_PASSWORD=...

FILESYSTEM_DISK=local
# Or use S3:
# FILESYSTEM_DISK=s3
# AWS_ACCESS_KEY_ID=...
# AWS_SECRET_ACCESS_KEY=...
# AWS_BUCKET=...

MAIL_MAILER=smtp
MAIL_HOST=...
MAIL_PORT=587
MAIL_USERNAME=...
MAIL_PASSWORD=...
MAIL_FROM_ADDRESS=noreply@yourdomain.com
```

## Security Checklist

- [ ] Change default admin password
- [ ] Enable HTTPS only
- [ ] Configure firewall
- [ ] Set up rate limiting
- [ ] Enable file upload scanning
- [ ] Regular security updates
- [ ] Database backups automated
- [ ] Error logging configured

## Monitoring

- Set up error tracking (Sentry, Loggly)
- Monitor server resources
- Set up uptime monitoring
- Configure email alerts for errors

