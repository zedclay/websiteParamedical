# 📍 Where to Find "Gestion des notes"

## Location

"Gestion des notes" (Notes Management) is located in the **Admin Dashboard** under the **"Notes"** tab.

## Step-by-Step Navigation

### 1. Log in as Admin
- Go to: `http://localhost:5173/login` (or your frontend URL)
- **Email**: `admin@institut.dz`
- **Password**: `admin123`

### 2. Access Admin Dashboard
- After logging in, you'll be redirected to the Admin Dashboard
- URL: `http://localhost:5173/admin/dashboard`

### 3. Click on "Notes" Tab
- At the top of the Admin Dashboard, you'll see several tabs:
  - 📊 **Tableau de bord** (Dashboard)
  - 👥 **Étudiants** (Students)
  - 📄 **Notes** ← **Click here!**
  - 📝 **Contenu** (Content)
  - 📢 **Annonces** (Announcements)

### 4. You'll See "Gestion des notes"
- Once you click the **"Notes"** tab, you'll see:
  - Heading: **"Gestion des notes"** (Notes Management)
  - Button: **"Téléverser une note"** (Upload a note)
  - List of all uploaded notes

## Visual Guide

```
Admin Dashboard
├── Tableau de bord (Dashboard)
├── Étudiants (Students)
├── Notes ← CLICK HERE
│   └── Gestion des notes
│       ├── [Upload Button]
│       └── [Notes List]
├── Contenu (Content)
└── Annonces (Announcements)
```

## Quick Access URL

If you're already logged in as admin, you can directly access:
- `http://localhost:5173/admin/dashboard` (then click "Notes" tab)

## What You'll See

When you're on the "Notes" tab, you'll see:

1. **Header Section**:
   - Title: "Gestion des notes"
   - Button: "Téléverser une note" (Upload a note)

2. **Notes List**:
   - Grid of all uploaded notes
   - Each note shows:
     - Title
     - Description
     - Download count
     - Creation date
     - Delete button

3. **Upload Modal** (when you click "Téléverser une note"):
   - Form to upload new notes
   - Fields for title, description, file, visibility, etc.

## Troubleshooting

### Can't see "Notes" tab?
- ✅ Make sure you're logged in as **admin** (not student)
- ✅ Check that your user role is `admin` in the database
- ✅ Try logging out and logging back in

### "Notes" tab is empty?
- ✅ This is normal if no notes have been uploaded yet
- ✅ Click "Téléverser une note" to upload your first note

### Can't access Admin Dashboard?
- ✅ Check that backend server is running: `php artisan serve`
- ✅ Check that frontend server is running: `npm run dev`
- ✅ Verify you're using the correct login credentials

---

**Quick Tip**: The "Notes" tab is the third tab from the left in the Admin Dashboard navigation bar.

