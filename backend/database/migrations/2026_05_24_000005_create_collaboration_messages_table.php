<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('collaboration_messages', function (Blueprint $table): void {
            $table->id();
            $table->foreignId('collaboration_thread_id')
                ->constrained()
                ->cascadeOnDelete();
            $table->string('sender_name')->default('Student');
            $table->string('sender_role')->default('student');
            $table->text('body');
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('collaboration_messages');
    }
};
