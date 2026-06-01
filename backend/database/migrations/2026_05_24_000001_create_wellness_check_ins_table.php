<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('wellness_check_ins', function (Blueprint $table): void {
            $table->id();
            $table->string('student_name')->default('Student');
            $table->unsignedTinyInteger('stress_level');
            $table->text('note')->nullable();
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('wellness_check_ins');
    }
};
