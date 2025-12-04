# Fix downloads_log Migration Issue

## Problem
`downloads_log` migration runs before `notes` table exists (alphabetical order), causing foreign key error.

## Solution: Fix the Migration File

Run these commands on the server:

```bash
cd ~/domains/infspsb.com/public_html/api

# Fix the downloads_log migration - create table without foreign key first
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

## Then Run Migrations Again

```bash
php artisan migrate:fresh --force
php artisan db:seed --force
```

## Add Foreign Key After All Tables Created

After migrations succeed, we can add the foreign key manually or create a separate migration.
