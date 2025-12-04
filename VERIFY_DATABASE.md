# Verify Database Content

## Alternative Ways to Check Database

Since `tinker` has issues, use these methods:

### Method 1: Direct MySQL Query via SSH

```bash
# Connect to MySQL
mysql -u u355260817_institut_db -p u355260817_institut_db
```

When prompted, enter your database password: `GodGod1998@@`

Then run:
```sql
SHOW TABLES;
SELECT COUNT(*) FROM users;
SELECT COUNT(*) FROM filieres;
SELECT COUNT(*) FROM announcements;
SELECT COUNT(*) FROM notes;
SELECT * FROM users LIMIT 5;
exit
```

### Method 2: Check via phpMyAdmin

1. Go to Hostinger hPanel
2. Click **"Databases"** → **"phpMyAdmin"**
3. Select your database: `u355260817_institut_db`
4. Check tables - you should see all tables listed
5. Click on `users` table - should show 4 rows
6. Click on `filieres` table - should show data
7. Click on `announcements` table - should show 8 rows

### Method 3: Create a Test PHP File

Create a file to check database:

```bash
cat > check_db.php << 'EOF'
<?php
require __DIR__ . '/vendor/autoload.php';

$app = require_once __DIR__ . '/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

try {
    $users = DB::table('users')->count();
    $filieres = DB::table('filieres')->count();
    $announcements = DB::table('announcements')->count();
    $notes = DB::table('notes')->count();
    
    echo "Users: $users\n";
    echo "Filieres: $filieres\n";
    echo "Announcements: $announcements\n";
    echo "Notes: $notes\n";
    
    echo "\n✅ Database is populated!\n";
} catch (Exception $e) {
    echo "Error: " . $e->getMessage() . "\n";
}
EOF

# Run it
php check_db.php
```

### Method 4: Test API Endpoints

Visit these URLs in your browser:
- `https://infspsb.com/api/public/filieres`
- `https://infspsb.com/api/public/announcements`

If they return JSON data, database is working!

