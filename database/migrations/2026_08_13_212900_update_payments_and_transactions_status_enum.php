<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Support\Facades\DB;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        try {
            DB::statement("ALTER TABLE payments MODIFY COLUMN status ENUM('pending', 'success', 'failed', 'cancelled') NOT NULL DEFAULT 'pending'");
        } catch (\Throwable $e) {}

        try {
            DB::statement("ALTER TABLE transactions MODIFY COLUMN status ENUM('pending', 'success', 'failed', 'refunded', 'cancelled') NOT NULL DEFAULT 'pending'");
        } catch (\Throwable $e) {}
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        try {
            DB::statement("ALTER TABLE payments MODIFY COLUMN status ENUM('pending', 'success', 'failed') NOT NULL DEFAULT 'pending'");
        } catch (\Throwable $e) {}

        try {
            DB::statement("ALTER TABLE transactions MODIFY COLUMN status ENUM('pending', 'success', 'failed', 'refunded') NOT NULL DEFAULT 'pending'");
        } catch (\Throwable $e) {}
    }
};
