<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up()
    {
        // First, drop the foreign key constraint on partner_id
        Schema::table('drivers', function (Blueprint $table) {
            $table->dropForeign(['partner_id']);
        });
        
        // Then drop the partner_id column
        Schema::table('drivers', function (Blueprint $table) {
            $table->dropColumn('partner_id');
        });
        
        // Create co_drivers pivot table
        Schema::create('co_drivers', function (Blueprint $table) {
            $table->id();
            $table->foreignId('driver_id')->constrained('drivers')->onDelete('cascade');
            $table->foreignId('co_driver_id')->constrained('drivers')->onDelete('cascade');
            $table->timestamps();
            
            // Ensure unique pairs
            $table->unique(['driver_id', 'co_driver_id']);
        });
    }

    public function down()
    {
        // Drop co_drivers table
        Schema::dropIfExists('co_drivers');
        
        // Restore partner_id column
        Schema::table('drivers', function (Blueprint $table) {
            $table->foreignId('partner_id')->nullable()->after('license_number');
        });
        
        // Restore foreign key
        Schema::table('drivers', function (Blueprint $table) {
            $table->foreign('partner_id')->references('id')->on('drivers')->onDelete('set null');
        });
    }
};
