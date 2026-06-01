<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('appointment_requests', function (Blueprint $table): void {
            $table->id();
            $table->string('student_name')->default('Student');
            $table->string('visit_type');
            $table->string('slot_time');
            $table->string('slot_detail')->nullable();
            $table->text('concern')->nullable();
            $table->unsignedTinyInteger('stress_level')->nullable();
            $table->string('status')->default('pending');
            $table->text('clinic_note')->nullable();
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('appointment_requests');
    }
};
