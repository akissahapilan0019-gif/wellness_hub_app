<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class CollaborationMessage extends Model
{
    use HasFactory;

    protected $fillable = [
        'collaboration_thread_id',
        'sender_name',
        'sender_role',
        'body',
    ];

    public function thread(): BelongsTo
    {
        return $this->belongsTo(CollaborationThread::class, 'collaboration_thread_id');
    }
}
