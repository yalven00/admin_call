<?php

namespace App\Models\Users;

use Illuminate\Database\Eloquent\Model;
use Storage;

class Contact extends Model
{
    protected $table = 'user_contacts';

    protected $fillable = [
        'id',
        'user_id',
        'type',
        'contact',
        'verified_at',
    ];

    protected $casts = [
        'created_at' => 'datetime',
        'updated_at' => 'datetime',
        'verified_at' => 'datetime',
    ];

    const TYPE_EMAIL = 1;
    const TYPE_PHONE = 2;

    public static $typeMap = [
        self::TYPE_EMAIL => 'email',
        self::TYPE_PHONE => 'phone',
    ];

    public function getTypeValueAttribute()
    {
        return Arr::get(self::$typeMap, $this->type, 'unknown');
    }
}
