#!/bin/bash
# Fix downloads_log migration - Run these commands on Hostinger server

cd ~/domains/infspsb.com/public_html/api

# Backup current migration
cp database/migrations/2025_12_04_102104_create_downloads_log_table.php database/migrations/2025_12_04_102104_create_downloads_log_table.php.backup

# Create fixed migration (without foreign key to notes - we'll add it later)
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

echo "Migration file fixed. Now run:"
echo "  php artisan migrate:fresh --force"
echo "  php artisan db:seed --force"

