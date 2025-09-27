<?php

namespace App\Models\File;

use Illuminate\Database\Eloquent\Model;

/**
 * Class Attachmentable.
 */
class Attachmentable extends Model
{
    /**
     * @var bool
     */
    public $timestamps = false;
    /**
     * @var string
     */
    protected $table = 'file_attachmentable';
}
