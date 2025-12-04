# Server Fix Commands - Run These on Hostinger

## Current Issue
`downloads_log` migration runs before `notes` table exists, causing foreign key error.

## Step 1: Check Migration Files Order

```bash
cd ~/domains/infspsb.com/public_html/api
ls -1 database/migrations/ | grep -E "notes|downloads" | sort
```

## Step 2: Fix the downloads_log Migration

```bash
cd ~/domains/infspsb.com/public_html/api

# Backup current migration
cp database/migrations/2025_12_04_102104_create_downloads_log_table.php database/migrations/2025_12_04_102104_create_downloads_log_table.php.backup

# Create fixed migration (remove foreign key constraint temporarily)
cat > database/migrations/2025_12_04_102104_create_downloads_log_table.php << 'MIGEOF'
<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('downloads_log', function (Blueprint $table) {
            $table->id();
            $table->unsignedBigInteger('note_id');
            $table->foreignId('student_id')->constrained('users')->onDelete('cascade');
            $table->timestamp('downloaded_at')->useCurrent();
            $table->string('ip_address', 45)->nullable();
            $table->text('user_agent')->nullable();
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('downloads_log');
    }
};
MIGEOF
```

## Step 3: Run Migrations Again

```bash
php artisan migrate:fresh --force
php artisan db:seed --force
```

## Step 4: Add Foreign Key Later (Optional)

After all tables are created, we can add the foreign key constraint in a separate migration or manually.

