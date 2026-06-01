<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('collaboration_threads', function (Blueprint $table): void {
            $table->id();
            $table->string('title');
            $table->string('category')->default('clinic');
            $table->string('priority')->default('normal');
            $table->string('status')->default('open');
            $table->string('created_by')->default('Student');
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('collaboration_threads');
    }
};
