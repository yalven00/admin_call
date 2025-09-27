<?php

namespace App\Models\Matrix;

class UsersWhoSharePrivateRooms extends Matrix
{
    protected $primaryKey = ['user_id', 'other_user_id', 'room_id'];
    public $incrementing = false;

    protected $fillable = [
        'user_id',
        'other_user_id',
        'room_id',
    ];
}
