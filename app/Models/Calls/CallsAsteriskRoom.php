<?php

namespace App\Models\Calls;

use Illuminate\Database\Eloquent\Model;


class CallsAsteriskRoom extends Model
{
    protected $primaryKey = 'asterisk_room';
    public $incrementing = false;


    /**
     * The attributes that are mass assignable.
     *
     * @var array<int, string>
     */
    protected $fillable = [
        'asterisk_room',
        'matrix_room',
        'created_at',
        'updated_at',
        'created_by',
    ];

    /**
     * The attributes that should be cast.
     *
     * @var array
     */
    protected $casts = [
        'created_at' => 'datetime',
    ];
}
