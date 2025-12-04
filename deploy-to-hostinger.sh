#!/bin/bash

# Hostinger Deployment Script
# Run this script to prepare your project for deployment

echo "🚀 Preparing project for Hostinger deployment..."
echo ""

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Check if we're in the right directory
if [ ! -d "backend" ] || [ ! -d "frontend" ]; then
    echo -e "${RED}❌ Error: Please run this script from the project root directory${NC}"
    exit 1
fi

echo -e "${YELLOW}Step 1: Building Frontend...${NC}"
cd frontend
if [ ! -f "package.json" ]; then
    echo -e "${RED}❌ Error: package.json not found${NC}"
    exit 1
fi

npm install
if [ $? -ne 0 ]; then
    echo -e "${RED}❌ Error: npm install failed${NC}"
    exit 1
fi

npm run build
if [ $? -ne 0 ]; then
    echo -e "${RED}❌ Error: Frontend build failed${NC}"
    exit 1
fi

echo -e "${GREEN}✅ Frontend built successfully${NC}"
cd ..

echo ""
echo -e "${YELLOW}Step 2: Preparing Backend...${NC}"
cd backend

# Install production dependencies
composer install --no-dev --optimize-autoloader
if [ $? -ne 0 ]; then
    echo -e "${RED}❌ Error: Composer install failed${NC}"
    exit 1
fi

echo -e "${GREEN}✅ Backend dependencies installed${NC}"

# Generate application key if .env doesn't exist
if [ ! -f ".env" ]; then
    echo -e "${YELLOW}⚠️  .env file not found. Creating from .env.example...${NC}"
    if [ -f ".env.example" ]; then
        cp .env.example .env
        php artisan key:generate
        echo -e "${GREEN}✅ .env file created${NC}"
    else
        echo -e "${RED}❌ Error: .env.example not found${NC}"
        exit 1
    fi
fi

cd ..

echo ""
echo -e "${YELLOW}Step 3: Creating deployment directories...${NC}"

# Create deployment directory structure
mkdir -p deploy/frontend
mkdir -p deploy/backend
mkdir -p deploy/backend-public

# Copy frontend build
echo "Copying frontend build files..."
cp -r frontend/dist/* deploy/frontend/

# Copy backend files (excluding unnecessary ones)
echo "Copying backend files..."
rsync -av --progress \
    --exclude='node_modules' \
    --exclude='.git' \
    --exclude='.env' \
    --exclude='storage/logs/*' \
    --exclude='storage/framework/cache/*' \
    --exclude='storage/framework/sessions/*' \
    --exclude='storage/framework/views/*' \
    --exclude='tests' \
    --exclude='.phpunit.result.cache' \
    backend/ deploy/backend/

# Copy backend public files
echo "Copying backend public files..."
cp -r backend/public/* deploy/backend-public/

echo -e "${GREEN}✅ Files prepared for deployment${NC}"

echo ""
echo -e "${YELLOW}Step 4: Creating .htaccess files...${NC}"

# Create .htaccess for backend API
cat > deploy/backend-public/.htaccess << 'EOF'
<IfModule mod_rewrite.c>
    <IfModule mod_negotiation.c>
        Options -MultiViews -Indexes
    </IfModule>

    RewriteEngine On

    # Handle Authorization Header
    RewriteCond %{HTTP:Authorization} .
    RewriteRule .* - [E=HTTP_AUTHORIZATION:%{HTTP:Authorization}]

    # Redirect Trailing Slashes If Not A Folder
    RewriteCond %{REQUEST_FILENAME} !-d
    RewriteCond %{REQUEST_URI} (.+)/$
    RewriteRule ^ %1 [L,R=301]

    # Send Requests To Front Controller...
    RewriteCond %{REQUEST_FILENAME} !-d
    RewriteCond %{REQUEST_FILENAME} !-f
    RewriteRule ^ index.php [L]
</IfModule>
EOF

echo -e "${GREEN}✅ .htaccess files created${NC}"

echo ""
echo -e "${GREEN}✅ Deployment preparation complete!${NC}"
echo ""
echo -e "${YELLOW}📦 Files ready in 'deploy' directory:${NC}"
echo "   - deploy/frontend/     → Upload to public_html/"
echo "   - deploy/backend/      → Upload outside public_html (e.g., laravel/)"
echo "   - deploy/backend-public/ → Upload to public_html/api/"
echo ""
echo -e "${YELLOW}📝 Next steps:${NC}"
echo "   1. Upload files to Hostinger via FTP/SFTP"
echo "   2. Create .env file on server with production values"
echo "   3. Set file permissions: chmod -R 755 storage bootstrap/cache"
echo "   4. Run: php artisan migrate --force"
echo "   5. Run: php artisan storage:link"
echo "   6. Run: php artisan optimize"
echo ""
echo -e "${GREEN}📖 See HOSTINGER_DEPLOYMENT_GUIDE.md for detailed instructions${NC}"

