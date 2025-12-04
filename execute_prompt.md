
# 🏥 COMPREHENSIVE PROMPT: Institut Paramédical Sidi Bel Abbès Website

> You are an expert full-stack developer tasked with **researching**, **designing**, **building**, **documenting**, and **delivering** a production-ready, beautiful web application for the **Institut Paramédical de Sidi Bel Abbès** (also known as "Institut National de Formation Supérieure Paramédicale de Sidi Bel Abbès", "INFSPM Sidi Bel Abbès", or "Institut paramédical Sidi Bel Abbes").

## 🔍 PHASE 1: DEEP RESEARCH & DATA COLLECTION (MANDATORY FIRST STEP)

**Before writing any code, you MUST perform comprehensive research:**

1. **Web Search Strategy:**
   - Search official institute website(s) and domains
   - Search University of Sidi Bel Abbès official announcements and pages
   - Search Facebook, Instagram, LinkedIn pages related to the institute
   - Search press releases, news articles, and educational publications
   - Search for public PDF documents, brochures, and academic materials
   - Search for public class lists, course catalogs, and module descriptions
   - Search for images: logos, building photos, campus images, medical equipment

2. **Data to Extract:**
   - **Filières** (programs/fields of study) - complete list with descriptions
   - **Spécialités** (specialties) - under each filière
   - **Établissements** (establishments/institutions) - associated with each spécialité
   - **Modules** (courses/subjects) - under each spécialité with codes, titles, descriptions
   - **Contact information** - emails, phone numbers, addresses
   - **Mission & Vision** - institutional goals and values
   - **History** - founding date, milestones, achievements
   - **Events** - upcoming events, news, announcements
   - **Images** - logo, campus photos, medical imagery, icons
   - **Faculty/Staff** information (if publicly available)
   - **Academic calendar** and important dates

3. **Documentation Requirements:**
   - Create a CSV file documenting ALL sources: URL, crawl date, data extracted
   - Cite sources in the final documentation
   - Flag any content that needs verification or permission
   - Respect robots.txt and copyright - only use publicly available materials

4. **Data Population:**
   - Use extracted content to create Laravel seeders
   - Populate database with real institute information
   - Create admin-editable content areas for easy updates

## 🛠️ TECH STACK & ARCHITECTURE

**Frontend:**
- **React** (v18+) with **Vite** for fast development (or Next.js if SSR needed)
- **UI Framework:** Tailwind CSS (preferred) or Chakra UI for medical-themed design
- **Animations:** Framer Motion for smooth transitions and Swiper.js for hero slider
- **State Management:** React Context API or Zustand for global state
- **HTTP Client:** Axios for API calls
- **Routing:** React Router v6

**Backend:**
- **Laravel** (v10+) with RESTful API architecture
- **Database:** MySQL or PostgreSQL
- **File Storage:** Secure storage system (local storage with access control or S3-compatible)
- **Authentication:** Laravel Sanctum for API token authentication
- **File Handling:** Laravel Storage with signed URLs for secure downloads

**Additional Tools:**
- **PDF Viewer:** react-pdf or PDF.js for inline PDF preview
- **Image Optimization:** Sharp or ImageMagick for thumbnails
- **Form Validation:** React Hook Form + Zod/Yup
- **Icons:** React Icons or Heroicons (medical-themed icons)
## 🔐 AUTHENTICATION & SECURITY (CRITICAL REQUIREMENTS)

**User Roles:**
- **Admin:** Full access to dashboard, can create/manage students, upload notes, manage content
- **Student:** Login-only access, can view/download their assigned notes

**Authentication Rules:**
1. **NO PUBLIC REGISTRATION:** Students **CANNOT** self-register. There must be NO registration page or signup form visible to students.
2. **Admin-Only Student Creation:** Only admins can create student accounts through the admin dashboard
3. **Student Account Creation Process:**
   - Admin enters student email and generates temporary password
   - System sends email with login credentials (optional but recommended)
   - Option to force password change on first login
   - Admin can reset passwords, deactivate accounts, view student activity

**Security Measures:**
- Strong password hashing: Laravel bcrypt/argon2
- Input validation and sanitization on all forms
- Rate limiting on authentication endpoints
- HTTPS enforcement in production
- CSRF protection on all forms
- Secure file uploads: MIME type validation, file size limits, virus scanning hooks
- Signed URLs or protected storage routes for file downloads
- Students can ONLY see files assigned to them (strict access control)
- Session management with secure cookies
- Password complexity requirements (configurable by admin)
## 📄 WEBSITE STRUCTURE & CONTENT

### **PUBLIC PAGES (Marketing/Presentation Site)**

**1. Home Page:**
- **Top Navigation Menu:** 
  - Sticky header that stays visible while scrolling
  - Logo on left, menu items center/right
  - Menu items: Home, About, Filières, Spécialités, Contact, Login (for students/admin)
  - Language switcher (Arabic/French) in header
  - Mobile-responsive hamburger menu
  
- **Hero Slider Section:**
  - Animated slider with smooth transitions (use Swiper.js)
  - Autoplay with pause on hover
  - 3-5 slides showcasing:
    - Institute mission/vision
    - Campus facilities
    - Student life
    - Academic excellence
    - Medical training environment
  - Navigation arrows and dots
  - Keyboard accessible (ARIA labels)
  - Call-to-action buttons on each slide
  - Beautiful medical-themed imagery

- **Home Page Sections:**
  - Welcome message and institute introduction
  - Quick links to all Filières
  - Featured Spécialités with icons
  - Statistics (number of students, filières, years of excellence)
  - Latest news/announcements
  - Contact information and location map
  - Footer with links, social media, copyright

**2. About Page:**
- Institute history and mission
- Vision and values
- Leadership team (if available from research)
- Campus facilities and infrastructure
- Achievements and accreditations
- Photo gallery

**3. Filières Page:**
- List all filières (programs) with descriptions
- Each filière card links to its spécialités
- Filter/search functionality
- Beautiful cards with icons and images

**4. Spécialités Page:**
- Organized by filière
- Each spécialité shows:
  - Name and description
  - Associated établissements (establishments)
  - List of modules under this spécialité
  - Duration, requirements, career prospects
  - Images and resources

**5. Modules Page:**
- Detailed module information:
  - Module code and title
  - Description and learning objectives
  - Credits/hours
  - Associated spécialité
  - Lecturers/instructors (if available)
  - Resources and downloadable materials (if public)
  - Prerequisites

**6. Contact Page:**
- Contact form
- Address, phone, email
- Map integration
- Office hours
- Social media links

### **ADMIN DASHBOARD (Protected Route)**

**Admin Features:**
- **Dashboard Overview:**
  - Statistics: total students, total notes, recent uploads
  - Recent activity log
  - Quick actions

- **Student Management:**
  - Create new student accounts (email + password)
  - List all students with search/filter
  - Edit student information
  - Reset passwords
  - Deactivate/activate accounts
  - Assign students to modules/spécialités
  - View student activity and download history

- **Content Management:**
  - Manage Filières (create, edit, delete)
  - Manage Spécialités (create, edit, delete, assign to filière)
  - Manage Établissements (create, edit, delete, assign to spécialité)
  - Manage Modules (create, edit, delete, assign to spécialité)
  - Edit About page, Contact info, Home page content

- **Notes Management:**
  - Upload notes (PDF or images: JPG, PNG)
  - Assign notes to:
    - Specific students (one-to-one)
    - Modules (all students in that module)
    - Spécialités (all students in that spécialité)
  - Bulk upload via CSV + ZIP file
  - Edit note metadata (title, description, visibility)
  - Delete notes
  - View download statistics per note

- **Announcements:**
  - Create/edit/delete announcements
  - Announcements visible to students on their dashboard

- **Settings:**
  - Site configuration
  - Email settings
  - File upload limits
  - Security settings

### **STUDENT PORTAL (Protected Route - Login Only)**

**Student Features:**
- **Login Page:**
  - Email and password fields
  - "Forgot password" link (sends reset email)
  - NO registration option visible

- **Student Dashboard:**
  - Welcome message with student name
  - Recent announcements from admin
  - Quick access to notes
  - Enrolled modules list

- **My Notes Section:**
  - List of all notes assigned to the student
  - Filter by module, spécialité, or file type
  - Search functionality
  - Each note shows:
    - Thumbnail/preview (for images) or PDF icon
    - Title and description
    - Module name
    - Upload date
    - File size
    - Preview button (opens modal with PDF viewer or image preview)
    - Download button (downloads the file)
  - Grid and list view options
  - Pagination for large lists

- **My Modules:**
  - List of modules student is enrolled in
  - Module details and resources
  - Notes available per module
## 🎨 UI/UX DESIGN REQUIREMENTS (MEDICAL NICHE - BEAUTIFUL & PROFESSIONAL)

**Design Theme: Medical/Healthcare Professional**
- **Color Palette:**
  - Primary: Trust-building blues (#0066CC, #004C99) and teals (#008B8B, #20B2AA)
  - Secondary: Clean whites (#FFFFFF) and light grays (#F5F5F5, #E8E8E8)
  - Accent: Medical greens (#4CAF50) for success states
  - Text: Dark grays (#2C3E50, #34495E) for readability
  - Avoid harsh reds - use softer warning colors

- **Typography:**
  - Headings: Bold, modern sans-serif (Inter, Poppins, or Montserrat)
  - Body: Clean, readable sans-serif (Open Sans, Roboto, or system fonts)
  - Large, readable font sizes (minimum 16px for body)
  - Clear hierarchy with proper heading sizes
  - Support for Arabic font rendering (Cairo, Tajawal, or similar)

- **Visual Elements:**
  - Medical-themed icons (stethoscope, medical cross, heart, etc.)
  - High-quality medical/clinical imagery
  - Clean, spacious layouts with plenty of white space
  - Subtle shadows and rounded corners for modern feel
  - Smooth animations and transitions (not jarring)
  - Professional photography of campus, labs, students

- **Component Design:**
  - Cards with subtle shadows and hover effects
  - Clear call-to-action buttons (prominent but not aggressive)
  - Form inputs with clear labels and helpful error messages
  - Loading states and skeleton screens
  - Toast notifications for success/error messages
  - Modal dialogs for previews and confirmations

- **Responsive Design:**
  - Mobile-first approach
  - Breakpoints: Mobile (< 768px), Tablet (768px - 1024px), Desktop (> 1024px)
  - Touch-friendly buttons and interactive elements (min 44x44px)
  - Optimized images for different screen sizes

- **Accessibility (WCAG AA Compliance):**
  - Color contrast ratios meet WCAG AA standards (4.5:1 for text)
  - Keyboard navigation support (Tab, Enter, Escape)
  - ARIA labels for screen readers
  - Focus indicators visible on all interactive elements
  - Alt text for all images
  - Semantic HTML structure

- **Animation Guidelines:**
  - Hero slider: Smooth fade/slide transitions (3-5 second intervals)
  - Page transitions: Subtle fade-ins
  - Hover effects: Gentle scale or shadow changes
  - Loading animations: Professional spinners or skeleton screens
  - Avoid excessive animations that distract from content

## 🌍 INTERNATIONALIZATION (i18n)

- **Supported Languages:**
  - **Arabic** (RTL support required)
  - **French** (primary language based on research)
  - **English** (optional, can be added later)

- **Implementation:**
  - Language switcher in header (flag icons or language names)
  - Default language based on majority of scraped content
  - All UI text translatable
  - Date/time formatting per locale
  - RTL layout support for Arabic
  - Store user language preference in database
## 🔌 API ENDPOINTS DESIGN

**Authentication:**
```
POST   /api/auth/login              - Student/Admin login (returns token)
POST   /api/auth/logout             - Logout (invalidate token)
POST   /api/auth/forgot-password    - Request password reset
POST   /api/auth/reset-password     - Reset password with token
GET    /api/auth/me                 - Get current user info
```

**Public Endpoints (No Auth Required):**
```
GET    /api/public/filieres         - List all filières
GET    /api/public/filieres/{id}    - Get filière details
GET    /api/public/specialites       - List specialités (filterable by filiere_id)
GET    /api/public/specialites/{id}  - Get spécialité details
GET    /api/public/modules           - List modules (filterable by specialite_id)
GET    /api/public/modules/{id}      - Get module details
GET    /api/public/establishments    - List établissements
GET    /api/public/announcements     - List published announcements
GET    /api/public/about             - Get about page content
GET    /api/public/contact           - Get contact information
```

**Student Endpoints (Requires Student Auth):**
```
GET    /api/student/dashboard        - Dashboard data (announcements, stats)
GET    /api/student/modules          - List enrolled modules
GET    /api/student/notes            - List assigned notes (with filters)
GET    /api/student/notes/{id}       - Get note details
GET    /api/student/notes/{id}/preview - Get preview URL (signed)
GET    /api/student/notes/{id}/download - Get download URL (signed, logs download)
GET    /api/student/profile          - Get student profile
PUT    /api/student/profile          - Update student profile
PUT    /api/student/change-password  - Change password
```

**Admin Endpoints (Requires Admin Auth):**
```
// Student Management
GET    /api/admin/students           - List all students (paginated, searchable)
POST   /api/admin/students           - Create new student
GET    /api/admin/students/{id}      - Get student details
PUT    /api/admin/students/{id}      - Update student
DELETE /api/admin/students/{id}      - Delete/deactivate student
POST   /api/admin/students/{id}/reset-password - Reset student password
POST   /api/admin/students/{id}/assign-modules - Assign modules to student
GET    /api/admin/students/{id}/activity - Get student activity log

// Content Management
GET    /api/admin/filieres           - List filières
POST   /api/admin/filieres           - Create filière
PUT    /api/admin/filieres/{id}      - Update filière
DELETE /api/admin/filieres/{id}     - Delete filière

GET    /api/admin/specialites        - List spécialités
POST   /api/admin/specialites        - Create spécialité
PUT    /api/admin/specialites/{id}   - Update spécialité
DELETE /api/admin/specialites/{id}   - Delete spécialité

GET    /api/admin/modules            - List modules
POST   /api/admin/modules            - Create module
PUT    /api/admin/modules/{id}       - Update module
DELETE /api/admin/modules/{id}      - Delete module

GET    /api/admin/establishments     - List établissements
POST   /api/admin/establishments     - Create établissement
PUT    /api/admin/establishments/{id} - Update établissement
DELETE /api/admin/establishments/{id} - Delete établissement

// Notes Management
GET    /api/admin/notes              - List all notes (paginated, filterable)
POST   /api/admin/notes              - Upload single note
POST   /api/admin/notes/bulk-upload - Bulk upload (ZIP + CSV)
GET    /api/admin/notes/{id}         - Get note details
PUT    /api/admin/notes/{id}         - Update note metadata
DELETE /api/admin/notes/{id}         - Delete note
POST   /api/admin/notes/{id}/assign  - Assign note to students/modules
GET    /api/admin/notes/{id}/stats   - Get download statistics

// Announcements
GET    /api/admin/announcements      - List announcements
POST   /api/admin/announcements     - Create announcement
PUT    /api/admin/announcements/{id} - Update announcement
DELETE /api/admin/announcements/{id} - Delete announcement

// Dashboard & Analytics
GET    /api/admin/dashboard          - Dashboard stats
GET    /api/admin/analytics/downloads - Download analytics
GET    /api/admin/analytics/students - Student activity analytics
GET    /api/admin/audit-logs         - View audit logs
```

**Response Format:**
```json
{
  "success": true,
  "data": {...},
  "message": "Optional message"
}
```

**Error Format:**
```json
{
  "success": false,
  "error": {
    "code": "ERROR_CODE",
    "message": "Human-readable error message",
    "details": {...}
  }
}
```

## 📊 DATA SEEDING & IMPORT

**Research & Scraping Instructions:**
1. **Sources to Search:**
   - Official institute website(s)
   - University of Sidi Bel Abbès official pages
   - Facebook, Instagram, LinkedIn pages
   - Press releases and news articles
   - Public PDF documents and brochures
   - Academic catalogs and course listings
   - Public image galleries

2. **Data Extraction:**
   - Extract filières, spécialités, établissements, modules
   - Extract contact information, addresses, emails
   - Download publicly available images (logo, campus photos)
   - Extract mission, vision, history text
   - Note source URL and crawl date for each piece of data

3. **Laravel Seeders:**
   - Create seeders for all tables
   - Use Faker for realistic placeholder data if needed
   - Include source citations in seeder comments
   - Create command: `php artisan institute:import --source=url` for re-importing

4. **CSV Export:**
   - Export all imported data with source URLs
   - Include crawl dates
   - Flag content needing verification
## 💾 DATABASE SCHEMA

**Core Tables:**

```sql
users
- id (primary key)
- name
- email (unique)
- password_hash
- role (enum: 'admin', 'student')
- locale (default: 'fr')
- must_change_password (boolean, default: false)
- email_verified_at (nullable)
- is_active (boolean, default: true)
- created_at, updated_at

filieres
- id (primary key)
- name (multilingual)
- slug (unique, for URLs)
- description (multilingual, text)
- image_url (nullable)
- order (integer, for sorting)
- is_active (boolean)
- created_at, updated_at

specialities
- id (primary key)
- filiere_id (foreign key -> filieres.id)
- name (multilingual)
- slug (unique)
- description (multilingual, text)
- image_url (nullable)
- duration (nullable, e.g., "3 years")
- order (integer)
- is_active (boolean)
- created_at, updated_at

establishments
- id (primary key)
- specialite_id (foreign key -> specialities.id)
- name (multilingual)
- address (text)
- contact_email (nullable)
- contact_phone (nullable)
- created_at, updated_at

modules
- id (primary key)
- specialite_id (foreign key -> specialities.id)
- code (e.g., "MOD101")
- title (multilingual)
- description (multilingual, text)
- credits (nullable, integer)
- hours (nullable, integer)
- order (integer)
- is_active (boolean)
- created_at, updated_at

notes
- id (primary key)
- module_id (foreign key -> modules.id, nullable)
- specialite_id (foreign key -> specialities.id, nullable)
- uploader_id (foreign key -> users.id, admin who uploaded)
- assigned_student_id (foreign key -> users.id, nullable - if null, assigned to module/specialite)
- title
- description (nullable, text)
- filename (original filename)
- stored_filename (hashed filename on disk)
- file_path (storage path)
- mime_type (e.g., 'application/pdf', 'image/jpeg')
- file_size (bytes)
- visibility (enum: 'private', 'module', 'specialite')
- download_count (integer, default: 0)
- created_at, updated_at

student_module_enrollments (pivot table)
- id (primary key)
- student_id (foreign key -> users.id)
- module_id (foreign key -> modules.id)
- enrolled_at (timestamp)
- created_at, updated_at

announcements
- id (primary key)
- title (multilingual)
- content (multilingual, text)
- author_id (foreign key -> users.id)
- is_published (boolean)
- published_at (nullable, timestamp)
- target_audience (enum: 'all', 'students', 'specific_specialite')
- created_at, updated_at

downloads_log
- id (primary key)
- note_id (foreign key -> notes.id)
- student_id (foreign key -> users.id)
- downloaded_at (timestamp)
- ip_address (nullable)
- user_agent (nullable)

audit_logs
- id (primary key)
- user_id (foreign key -> users.id, nullable)
- action (string, e.g., 'student_created', 'note_uploaded')
- model_type (string, e.g., 'User', 'Note')
- model_id (integer)
- changes (json, nullable)
- ip_address (nullable)
- created_at
```

## 📁 FILE HANDLING & STORAGE

**File Storage Structure:**
```
storage/
  app/
    public/
      notes/
        {filiere_slug}/
          {specialite_slug}/
            {module_code}/
              {student_email}/  (for private notes)
              shared/  (for module-level notes)
            shared/  (for specialite-level notes)
        thumbnails/  (for PDF thumbnails and image previews)
    private/
      notes/  (if using private storage)
```

**File Upload Rules:**
- **Allowed Types:** PDF, JPG, JPEG, PNG
- **Max File Size:** 50MB per file (configurable)
- **Naming:** Hash original filename for security (store original in DB)
- **Thumbnails:** Generate thumbnails for images and PDF first page
- **Virus Scanning:** Integrate ClamAV or similar (optional but recommended)

**File Access Control:**
- Students can only download files assigned to them
- Use Laravel signed URLs with expiration (e.g., 1 hour)
- Validate user permissions before generating download URL
- Log all downloads for audit trail

**Bulk Upload Feature:**
- Admin can upload ZIP file containing multiple notes
- CSV file maps filenames to students/modules
- Extract and validate all files
- Create database records for each file
- Show progress and results summary
## 🧪 TESTING & QUALITY ASSURANCE

**Backend Testing (Laravel/PHPUnit):**
- Unit tests for models, services, helpers
- Feature tests for API endpoints
- Authentication and authorization tests
- File upload and storage tests
- Database seeder tests
- Test coverage minimum: 80%

**Frontend Testing:**
- Component tests using React Testing Library
- Integration tests for user flows
- Accessibility tests (a11y)
- Visual regression tests (optional but recommended)

**End-to-End Testing (Cypress/Playwright):**
- Student login and note viewing flow
- Admin student creation flow
- Admin note upload and assignment flow
- File download flow
- Cross-browser testing (Chrome, Firefox, Safari)

**Security Testing:**
- File upload security (MIME validation, size limits, malicious file detection)
- Authentication flow security (brute force protection, session management)
- Access control tests (students cannot access other students' files)
- SQL injection and XSS prevention tests
- CSRF protection tests
- Signed URL expiration tests

**Performance Testing:**
- API response time benchmarks
- File upload/download performance
- Database query optimization
- Image optimization and lazy loading
- Frontend bundle size optimization

## 🚀 DEPLOYMENT & DEVOPS

**Docker Setup:**
- `Dockerfile` for Laravel backend
- `Dockerfile` for React frontend (or use Nginx for static build)
- `docker-compose.yml` for local development:
  - PHP-FPM service
  - Nginx service
  - MySQL/PostgreSQL service
  - Redis service (for caching/sessions, optional)
- Production-ready Dockerfiles with multi-stage builds
- Environment-specific configurations

**CI/CD Pipeline (GitHub Actions):**
- Run tests on pull requests
- Run linters (PHP CS Fixer, ESLint)
- Build frontend assets
- Run security scans
- Deploy to staging/production on merge to main
- Automated database migrations

**Environment Variables:**
```env
# Application
APP_NAME="Institut Paramédical Sidi Bel Abbès"
APP_ENV=production
APP_KEY=base64:...
APP_DEBUG=false
APP_URL=https://yourdomain.com

# Database
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=institut_db
DB_USERNAME=...
DB_PASSWORD=...

# File Storage
FILESYSTEM_DISK=local  # or 's3'
AWS_ACCESS_KEY_ID=...
AWS_SECRET_ACCESS_KEY=...
AWS_DEFAULT_REGION=...
AWS_BUCKET=...

# Mail
MAIL_MAILER=smtp
MAIL_HOST=...
MAIL_PORT=...
MAIL_USERNAME=...
MAIL_PASSWORD=...
MAIL_FROM_ADDRESS=noreply@yourdomain.com

# Frontend
VITE_API_URL=https://api.yourdomain.com
```

**Deployment Options:**
- **Laravel Forge / Ploi:** One-click deployment recipes
- **DigitalOcean App Platform:** Docker-based deployment
- **AWS Elastic Beanstalk:** PHP/Laravel platform
- **Heroku:** With buildpacks
- **VPS:** Manual deployment guide with Nginx, Let's Encrypt SSL

**Production Checklist:**
- [ ] HTTPS enabled (SSL certificate)
- [ ] Environment variables configured
- [ ] Database migrations run
- [ ] Storage directories have correct permissions
- [ ] Queue workers running (if using queues)
- [ ] Scheduled tasks configured (cron)
- [ ] Error logging configured (Sentry, Loggly, etc.)
- [ ] Backup strategy in place
- [ ] CDN configured for static assets (optional)
## 📚 DOCUMENTATION & DELIVERABLES

**Required Documentation:**

1. **README.md:**
   - Project overview and features
   - Tech stack and architecture
   - Installation instructions (local development)
   - Environment variables list
   - Database setup and migrations
   - Seeder and import instructions
   - API documentation link
   - Deployment guide
   - Troubleshooting section

2. **API Documentation:**
   - Complete endpoint list with examples
   - Request/response formats
   - Authentication methods
   - Error codes and handling
   - Rate limiting information
   - Use Postman collection or Swagger/OpenAPI

3. **Admin Manual:**
   - How to create admin account (first-time setup)
   - How to create student accounts
   - How to upload notes (single and bulk)
   - How to assign notes to students/modules
   - How to manage content (filières, spécialités, modules)
   - How to create announcements
   - How to view analytics and reports
   - Screenshots for each major action

4. **Student Manual:**
   - How to login
   - How to view notes
   - How to preview PDFs/images
   - How to download notes
   - How to filter and search notes
   - How to view announcements
   - FAQ section

5. **Developer Documentation:**
   - Code structure and organization
   - Database schema ERD
   - Component library documentation
   - Contributing guidelines
   - Code style guide

6. **Source Citations:**
   - CSV file with all scraped sources
   - URL, crawl date, data extracted
   - Notes on content needing verification

**Deliverables Checklist:**
- [ ] Complete source code repository
- [ ] README with setup instructions
- [ ] Admin manual (PDF or markdown)
- [ ] Student manual (PDF or markdown)
- [ ] API documentation
- [ ] Database seeders with real/realistic data
- [ ] Docker configuration files
- [ ] CI/CD configuration
- [ ] Source citations CSV
- [ ] Deployment guide
- [ ] Environment variables template (.env.example)

## ✅ ACCEPTANCE CRITERIA (MUST PASS ALL)

**Functional Requirements:**
1. ✅ **Public Website:**
   - Home page with animated hero slider (Swiper.js)
   - Sticky navigation menu
   - About page with institute information
   - Filières page listing all programs
   - Spécialités page organized by filière
   - Modules page with detailed information
   - Contact page with form and map
   - All content populated with real institute data (or realistic placeholders with source citations)

2. ✅ **Admin Dashboard:**
   - Admin can create student accounts (email + password)
   - Admin can upload notes (PDF/images) and assign to students/modules
   - Admin can manage all content (filières, spécialités, établissements, modules)
   - Admin can create announcements
   - Admin can view analytics and activity logs
   - Bulk upload feature for notes

3. ✅ **Student Portal:**
   - Students CANNOT register (no registration page exists)
   - Students can login with admin-provided credentials
   - Students see ONLY their assigned notes
   - Students can preview notes (PDF viewer or image preview)
   - Students can download their notes
   - Students see announcements from admin
   - Students can view their enrolled modules

4. ✅ **Security:**
   - Secure file storage with access control
   - Signed URLs for downloads (expire after set time)
   - Students cannot access other students' files
   - Strong password hashing
   - CSRF protection
   - Input validation and sanitization
   - Rate limiting on auth endpoints

5. ✅ **UI/UX:**
   - Beautiful medical-themed design
   - Mobile-responsive (works on all devices)
   - WCAG AA accessible (keyboard navigation, screen readers, contrast)
   - Smooth animations and transitions
   - Professional color scheme (blues, teals, whites)
   - Clear typography and spacing

6. ✅ **Technical:**
   - Tests written and passing (80%+ coverage)
   - CI/CD pipeline configured
   - Docker setup for local development
   - Production deployment guide
   - Code follows best practices
   - Performance optimized

## 🎯 EXTRA FEATURES (RECOMMENDED)

**Nice-to-Have Enhancements:**
- **Advanced Search:** Full-text search across modules and notes
- **Filters:** Filter notes by module, spécialité, file type, date
- **Analytics Dashboard:** 
  - Download statistics per note
  - Student activity tracking
  - Most accessed modules
  - Usage graphs and charts
- **Notifications:** Email notifications for new notes/announcements
- **Favorites:** Students can bookmark favorite notes
- **Comments:** Students can add notes/comments to their files (private)
- **Instructor Role:** Future role for instructors to upload notes
- **Calendar Integration:** Academic calendar with important dates
- **News/Blog:** News section for institute updates
- **Gallery:** Photo gallery of campus, events, activities
- **Online Forms:** Contact forms, application forms (if needed)
- **Dark Mode:** Optional dark theme toggle

## 🔍 DEEP RESEARCH STEP (EXPLICIT INSTRUCTIONS)

**Step 1: Normalize Institute Names**
- Search variations: "Institut Paramédical Sidi Bel Abbès", "INFSPM Sidi Bel Abbès", "Institut National de Formation Supérieure Paramédicale de Sidi Bel Abbès"
- Check official domains and subdomains
- Verify with University of Sidi Bel Abbès official pages
- Document all name variations found

**Step 2: Comprehensive Web Crawling**
- Official institute website(s) - extract all pages
- University of Sidi Bel Abbès announcements and pages
- Facebook, Instagram, LinkedIn official pages
- Press releases and news articles
- Public PDF documents (brochures, catalogs, course lists)
- Image galleries (campus photos, logo, facilities)
- Academic calendars and event pages

**Step 3: Data Extraction**
- Extract filières (programs) with descriptions
- Extract spécialités under each filière
- Extract établissements associated with spécialités
- Extract modules (courses) with codes, titles, descriptions
- Extract contact information (emails, phones, addresses)
- Extract mission, vision, history text
- Download publicly available images
- Note: If modules not publicly listed, create clearly-labeled placeholder modules and flag as "needs verification" in admin

**Step 4: Content Organization**
- Structure data hierarchically: Filière → Spécialité → Établissement → Modules
- Create CSV with all extracted data + source URLs + crawl dates
- Store images with proper naming and organization
- Flag any content requiring permission or verification

**Step 5: Legal Compliance**
- Respect robots.txt files
- Only download publicly available materials
- Do not copy copyrighted content behind paywalls
- Store source citations for all content
- Flag restricted content for manual permission

## 📋 NON-FUNCTIONAL REQUIREMENTS

**Security & Privacy:**
- Student accounts ONLY via admin - NO registration page visible
- Minimal PII exposure - do not show student emails on public pages
- Admin accounts only accessible in admin area
- Secure password storage and transmission
- Regular security audits recommended

**Performance:**
- Lazy-load PDFs and large images
- Generate thumbnails for quick preview
- Paginate long lists (notes, students, modules)
- Optimize database queries (use eager loading)
- Cache frequently accessed data
- Compress images and assets
- Use CDN for static assets (optional)

**Internationalization:**
- Support Arabic (RTL) and French
- Default language based on majority of scraped content
- Store translations in database or JSON files
- Language switcher in header
- Proper date/time formatting per locale

**Accessibility:**
- WCAG AA compliance
- Keyboard navigation support
- Screen reader compatibility
- High contrast ratios
- Focus indicators
- Alt text for images

## 🎬 QUICK START PROMPTS

### **Short Prompt (2-3 sentences):**
> Build a production-ready React + Laravel web application for Institut Paramédical Sidi Bel Abbès. First, perform deep web research to extract filières, spécialités, établissements, and modules from official sources. Then build: (1) public marketing site with animated hero slider, (2) admin dashboard to create students and upload/assign notes, (3) student login portal to view/download PDF/image notes. Include beautiful medical-themed UI, Arabic/French i18n, secure file storage, tests, Docker, and full documentation.

### **Medium Prompt (1 paragraph):**
> Create a complete React (Vite) + Laravel (10) web application for Institut Paramédical de Sidi Bel Abbès. Start with comprehensive web research of official institute pages, University announcements, and social media to extract real content (filières, spécialités, établissements, modules). Build a public website with animated Swiper.js hero slider, sticky navigation, and pages for filières/spécialités/modules. Implement an admin dashboard where admins can create student accounts (NO public registration), upload notes (PDF/images), and assign them to students/modules. Build a student portal where students login to view and download only their assigned notes. Use beautiful medical-themed UI (blues/teals), support Arabic/French, implement secure file storage with signed URLs, write tests, configure Docker and CI/CD, and provide complete documentation with source citations.

### **Full Prompt:**
> Use the complete specification above in this document.

---

## 🚀 IMPLEMENTATION PRIORITY

**Phase 1 (Core Features):**
1. Research and data extraction
2. Database schema and migrations
3. Authentication system (admin/student)
4. Basic admin dashboard (student creation)
5. Basic student portal (login, view notes)
6. File upload and storage system

**Phase 2 (Content & UI):**
1. Public website pages
2. Animated hero slider
3. Content management (filières, spécialités, modules)
4. Beautiful medical-themed UI
5. Responsive design

**Phase 3 (Polish & Security):**
1. Security hardening
2. Testing suite
3. Performance optimization
4. Documentation
5. Deployment setup

---

## 📝 NOTES FOR AI DEVELOPER

- **Start with research** - don't skip the data collection phase
- **Use real institute data** - populate with actual information found
- **Cite all sources** - document where content came from
- **Security first** - implement proper access controls from the start
- **Mobile-first** - ensure it works beautifully on all devices
- **Test thoroughly** - especially file access and authentication
- **Document everything** - future maintainers will thank you

---

**Good luck building this amazing application! 🏥✨**
