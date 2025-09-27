<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Storage;

class UserCheckcode extends Model
{
    public $incrementing = false;

    protected $fillable = [
        'id', 'code',
    ];
}
