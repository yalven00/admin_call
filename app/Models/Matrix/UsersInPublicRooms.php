<?php

namespace App\Models\Matrix;

class UsersInPublicRooms extends Matrix
{
    protected $primaryKey = ['user_id', 'room_id'];
    public $incrementing = false;

    protected $fillable = [
        'user_id',
        'room_id',
    ];
}
