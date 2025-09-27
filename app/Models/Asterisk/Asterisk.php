<?php

namespace App\Models\Asterisk;

use Illuminate\Database\Eloquent\Model;


class Asterisk extends Model
{
    protected $connection= 'asterisk';
    public $timestamps = false;
}
