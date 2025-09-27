<?php

namespace App\Models\Asterisk;

class PsAors extends Asterisk
{
    protected $fillable = [
        'id',
        'max_contacts',
        'remove_existing',
    ];
}
