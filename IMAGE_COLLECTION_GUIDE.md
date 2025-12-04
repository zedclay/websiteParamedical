# Image Collection Guide

## Overview
This guide explains how to collect and add images from the INPFP website to the application.

## Image Sources

### Primary Sources
1. **INPFP Official Website**
   - Main site: https://www.inpfp.dz/
   - Photo galleries: https://www.inpfp.dz/?-Galerie-Photos-
   - Program pages: Various program-specific pages

2. **Program-Specific Images**
   - Each program page may contain relevant images
   - Check individual program pages for course-related images

3. **Institute Photos**
   - Campus photos
   - Building exteriors/interiors
   - Medical equipment
   - Student activities
   - Graduation ceremonies

## Image Collection Process

### Step 1: Identify Images Needed

1. **Filière Images** (Program category images)
   - Soins Infirmiers
   - Kinésithérapie
   - Techniques de Laboratoire
   - Radiologie et Imagerie Médicale
   - Ergothérapie
   - Assistance Médicale
   - Assistance Sociale
   - Psychomotricité
   - Sage-Femme

2. **Speciality Images** (Program-specific images)
   - Each Licence Professionnalisante program
   - Student activities related to each program
   - Equipment/tools used in each program

3. **General Images**
   - Institute logo
   - Campus photos
   - Building photos
   - Medical equipment
   - Student life photos

### Step 2: Download Images

**Method 1: Browser Download**
1. Visit the INPFP website
2. Right-click on images
3. Select "Save Image As..."
4. Save to appropriate folder

**Method 2: Browser Developer Tools**
1. Open browser DevTools (F12)
2. Go to Network tab
3. Filter by "Img"
4. Reload page
5. Right-click images → Save

**Method 3: Command Line (wget/curl)**
```bash
# Example: Download images from a page
wget -r -l1 -H -t1 -nd -N -np -A.jpg,.jpeg,.png -erobots=off https://www.inpfp.dz/?-Galerie-Photos-
```

### Step 3: Organize Images

Create the following folder structure:
```
frontend/public/images/
├── filieres/
│   ├── soins-infirmiers.jpg
│   ├── kinesitherapie.jpg
│   ├── techniques-laboratoire.jpg
│   └── ...
├── specialities/
│   ├── licence-infirmier-sante-publique.jpg
│   ├── licence-kinesitherapeute-sante-publique.jpg
│   └── ...
├── institute/
│   ├── logo.png
│   ├── campus-1.jpg
│   ├── building-exterior.jpg
│   └── ...
└── general/
    ├── hero-slider-1.jpg
    ├── hero-slider-2.jpg
    └── ...
```

### Step 4: Update Database

After collecting images, update the database:

```bash
# Update filieres with image URLs
php artisan tinker
```

```php
// Example: Update a filiere with image
$filiere = App\Models\Filiere::where('slug', 'soins-infirmiers')->first();
$filiere->image_url = '/images/filieres/soins-infirmiers.jpg';
$filiere->save();
```

Or update seeders directly with image URLs.

## Image Requirements

### Technical Specifications
- **Format:** JPG, PNG, or WebP
- **Size:** 
  - Hero images: 1920x1080px (16:9)
  - Thumbnails: 400x300px (4:3)
  - Logos: 200x200px (square)
- **File Size:** 
  - Optimize images (use tools like TinyPNG, ImageOptim)
  - Target: < 500KB per image
  - Thumbnails: < 100KB

### Content Guidelines
- Use high-quality, professional images
- Ensure images are relevant to the content
- Respect copyright - only use images from INPFP or with permission
- Include alt text for accessibility

## Image Optimization Tools

1. **Online Tools:**
   - TinyPNG: https://tinypng.com/
   - Squoosh: https://squoosh.app/
   - ImageOptim: https://imageoptim.com/

2. **Command Line:**
   ```bash
   # Install ImageMagick
   brew install imagemagick
   
   # Optimize images
   convert input.jpg -quality 85 -resize 1920x1080 output.jpg
   ```

## Legal Considerations

- **Copyright:** Ensure you have permission to use images
- **Attribution:** If required, credit the source
- **Terms of Use:** Check INPFP website terms of use
- **Privacy:** Ensure no personal information is visible in images

## Quick Start

1. Visit: https://www.inpfp.dz/?-Galerie-Photos-
2. Browse available photos
3. Download relevant images
4. Optimize images
5. Place in `frontend/public/images/` directory
6. Update database records with image URLs

## Notes

- Images from external websites should be downloaded and hosted locally
- Don't hotlink to external images (they may break)
- Always optimize images for web performance
- Consider using a CDN for production deployment

