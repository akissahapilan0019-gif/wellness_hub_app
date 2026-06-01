<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;

class CollaborationThread extends Model
{
    use HasFactory;

    protected $fillable = [
        'title',
        'category',
        'priority',
        'status',
        'created_by',
    ];

    public function messages(): HasMany
    {
        return $this->hasMany(CollaborationMessage::class);
    }
}
