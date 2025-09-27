<?php

namespace App\Models;

use App\Models\Traits\HasImage;
use App\Models\Traits\HasMeta;
use App\Models\Traits\HasTags;
use App\Models\Traits\Sortable;
use Illuminate\Database\Eloquent\Model;
use Spatie\Permission\Traits\HasRoles;

class Page extends Model
{
    use HasImage, Sortable, HasRoles;
    protected $imagePath = 'pages';

    protected $fillable = [
        'title', 'code', 'preview_text', 'content', 'visible', 'category_id', 'created_at', 'updated_at', 'order', 'created_by', 'updated_by', 'image_id', 'path'
    ];

    public function image()
    {
        return $this->belongsTo(Image::class, 'image_id', 'id');
    }

    public function tags()
    {
        return $this->morphToMany(Tag::class, 'taggable');
    }

    public function categories()
    {
        return $this->belongsToMany(PagesCategory::class,'pages_parents','page_id','category_id');
    }

    public function guardName()
    {
        return 'web';
    }
}
