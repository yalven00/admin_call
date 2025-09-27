<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Storage;

class Image extends Model
{
    const API_IMG_PATH = '/storage/';

    protected $fillable = [
        'path', 'alt', 'size', 'original_name'
    ];

    protected $appends = [
        'url'
    ];

    public function getUrlAttribute()
    {
        return self::API_IMG_PATH . $this->path;
    }

    protected static function boot()
    {
        parent::boot();
        static::deleted(function ($model) {
            Storage::disk('public')->delete($model->path);
        });
    }
}
