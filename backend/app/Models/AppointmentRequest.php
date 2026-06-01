<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class AppointmentRequest extends Model
{
    use HasFactory;

    protected $fillable = [
        'user_id',
        'student_name',
        'visit_type',
        'slot_time',
        'slot_detail',
        'concern',
        'stress_level',
        'status',
        'clinic_note',
    ];

    public function user()
    {
        return $this->belongsTo(User::class);
    }
}
