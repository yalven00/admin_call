<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Notification extends Model
{
    protected $fillable = [
        'id',
        'type',
        'action_type',
        'action_type_description',
        'action_for_object_id',
        'is_readed',
        'json',
    ];

    protected $casts = [
        'created_at' => 'datetime',
        'updated_at' => 'datetime',
        'json' => 'object'
    ];
}
