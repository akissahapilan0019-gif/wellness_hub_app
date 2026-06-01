<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class WellnessCheckIn extends Model
{
    use HasFactory;

    protected $fillable = [
        'student_name',
        'stress_level',
        'note',
    ];
}
