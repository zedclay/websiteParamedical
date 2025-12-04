# 📚 Guide: How to Upload PDF Notes for Students

This guide will walk you through uploading PDF notes and assigning them to students, modules, or specialities.

## 🎯 Quick Start

### Step 1: Access Admin Dashboard
1. Log in as an admin user:
   - **Email**: `admin@institut.dz`
   - **Password**: `admin123`
2. Navigate to **"Gestion des notes"** (Notes Management) tab in the admin dashboard

### Step 2: Upload a Note
1. Click the **"Téléverser une note"** (Upload a note) button
2. Fill in the upload form:
   - **Titre** (Title): Enter a descriptive title (e.g., "Cours d'Anatomie - Chapitre 1")
   - **Description** (Optional): Add a description
   - **Fichier** (File): Select a PDF, JPG, JPEG, or PNG file (max 50MB)
   - **Visibilité** (Visibility): Choose how to share the note

### Step 3: Choose Visibility Type

#### Option A: Private Note (for a specific student)
1. Select **"Privé (étudiant spécifique)"** from the Visibilité dropdown
2. Select the **student** from the dropdown that appears
3. Only that specific student will see this note

**Use Case**: Personal feedback, individual assignments, or notes for a specific student

#### Option B: Module Note (for all students in a module)
1. Select **"Module"** from the Visibilité dropdown
2. Select the **module** from the dropdown that appears
3. All students enrolled in that module will see this note

**Use Case**: Course materials, lecture notes, or assignments for a specific course

#### Option C: Speciality Note (for all students in a speciality)
1. Select **"Spécialité"** from the Visibilité dropdown
2. Select the **speciality** from the dropdown that appears
3. All students in that speciality will see this note

**Use Case**: General announcements, program-wide documents, or resources for an entire program

#### Option D: General Semester/Year Notes
To create notes visible to ALL students (like calendars, schedules, regulations):
- Select **"Spécialité"** visibility
- Leave module_id, specialite_id, and assigned_student_id empty
- These notes will appear in the "Vue d'ensemble" (Overview) tab for all students

### Step 4: Submit
1. Click **"Téléverser"** (Upload) button
2. Wait for the success message
3. The note will appear in the notes list

---

## 📋 Detailed Instructions

### Supported File Types
- ✅ **PDF** (`.pdf`) - Recommended for documents
- ✅ **Images**: JPG (`.jpg`, `.jpeg`), PNG (`.png`)

### File Size Limit
- Maximum file size: **50MB** per file
- If your file is larger, consider compressing it or splitting it into multiple parts

### Visibility Options Explained

#### 1. Private (Privé)
- **Who sees it**: Only the selected student
- **Use for**: 
  - Personal feedback
  - Individual assignments
  - Student-specific documents
- **Required field**: Student selection

#### 2. Module
- **Who sees it**: All students enrolled in the selected module
- **Use for**:
  - Course materials
  - Lecture notes
  - Module-specific assignments
  - Course announcements
- **Required field**: Module selection

#### 3. Speciality (Spécialité)
- **Who sees it**: All students in the selected speciality
- **Use for**:
  - Program-wide documents
  - Speciality announcements
  - General resources
  - Regulations and guides
- **Required field**: Speciality selection

---

## 🔍 Finding Students, Modules, and Specialities

### Finding a Student
1. Go to **"Gestion des étudiants"** (Students Management) tab
2. Use the search bar to find students by name or email
3. Note the student's name/email for reference when uploading notes

### Finding a Module
1. Go to **"Gestion du contenu"** (Content Management) tab
2. Click on **"Modules"** sub-tab
3. Browse modules by speciality
4. Note the module name/code for reference

### Finding a Speciality
1. Go to **"Gestion du contenu"** (Content Management) tab
2. Click on **"Spécialités"** sub-tab
3. Browse specialities by filière
4. Note the speciality name/code for reference

---

## 📤 Bulk Upload (Coming Soon)

Currently, notes must be uploaded one at a time. A bulk upload feature is planned for the future that will allow:
- Uploading multiple files at once
- Assigning notes to multiple students via CSV
- Batch processing of notes

---

## ✅ Verification

After uploading a note:

1. **Check the notes list**: The note should appear in the "Gestion des notes" page
2. **Test as student**: Log in as the assigned student and check:
   - **"Vue d'ensemble"** tab: Should show the note if it's general or assigned to them
   - **"Mes Notes"** tab: Should list the note
   - **Preview**: Click "Aperçu" to preview the note
   - **Download**: Click "Télécharger" to download the note

---

## 🐛 Troubleshooting

### Error: "Validation failed"
- **Check**: All required fields are filled
- **Check**: File size is under 50MB
- **Check**: File type is PDF, JPG, JPEG, or PNG
- **Check**: Student/Module/Speciality is selected based on visibility type

### Error: "File not found" when student tries to access
- **Check**: File was uploaded successfully (check notes list)
- **Check**: Storage symlink exists: Run `php artisan storage:link` in backend directory
- **Check**: File permissions are correct

### Note doesn't appear for student
- **Check**: Correct visibility type selected
- **Check**: Student is enrolled in the module (for module visibility)
- **Check**: Student is in the speciality (for speciality visibility)
- **Check**: Student is correctly assigned (for private visibility)

### File upload fails
- **Check**: Backend server is running (`php artisan serve`)
- **Check**: Storage directory is writable: `storage/app/public/notes/`
- **Check**: PHP upload limits in `php.ini`:
  - `upload_max_filesize = 50M`
  - `post_max_size = 50M`

---

## 📝 Example Scenarios

### Scenario 1: Upload Lecture Notes for a Module
1. **Title**: "Anatomie - Système Cardiovasculaire"
2. **Description**: "Notes de cours sur le système cardiovasculaire"
3. **File**: `anatomie_cardiovasculaire.pdf`
4. **Visibility**: Module
5. **Module**: Select "Anatomie et Physiologie"
6. **Result**: All students enrolled in "Anatomie et Physiologie" can see and download this note

### Scenario 2: Upload Personal Feedback for a Student
1. **Title**: "Retour sur Devoir - Ahmed Benali"
2. **Description**: "Commentaires sur le devoir de la semaine dernière"
3. **File**: `feedback_ahmed.pdf`
4. **Visibility**: Private
5. **Student**: Select "Ahmed Benali"
6. **Result**: Only Ahmed Benali can see this note

### Scenario 3: Upload Academic Calendar
1. **Title**: "Calendrier Académique 2024-2025"
2. **Description**: "Calendrier complet de l'année académique"
3. **File**: `calendrier_2024_2025.pdf`
4. **Visibility**: Speciality
5. **Speciality**: Select any speciality (or leave empty for all students)
6. **Result**: All students in that speciality (or all students) can see this note

---

## 🔐 Security Notes

- ✅ All file uploads are validated for type and size
- ✅ Files are stored securely in `storage/app/public/notes/`
- ✅ Access is controlled by authentication and authorization
- ✅ Students can only see notes assigned to them or their modules/specialities
- ✅ Download activity is logged for analytics

---

## 📞 Need Help?

If you encounter issues:
1. Check the browser console for errors (F12)
2. Check the backend logs: `storage/logs/laravel.log`
3. Verify file permissions and storage symlink
4. Ensure backend server is running

---

**Last Updated**: December 2024
**Version**: 1.0

