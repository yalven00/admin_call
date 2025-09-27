<?php

namespace App\Models;

use App\Models\Traits\HasImage;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Arr;
use Spatie\Permission\Traits\HasRoles;

class PagesCategory extends Model
{
    use HasImage, HasRoles;

    protected $imagePath = 'pages_categories';

    const TEMPLATE_TYPE_NEWS = 0;
    const TEMPLATE_TYPE_ARTICLES = 1;
    const TEMPLATE_TYPE_VIDEO = 2;
    const TEMPLATE_TYPE_VACANCIES = 3;

    public static $templateTypeMap = [
        self::TEMPLATE_TYPE_NEWS => 'news',
        self::TEMPLATE_TYPE_ARTICLES => 'articles',
        self::TEMPLATE_TYPE_VIDEO => 'video',
        self::TEMPLATE_TYPE_VACANCIES => 'vacancies',
    ];

    protected $fillable = [
        'code', 'title', 'parent_id', 'created_by', 'updated_by', 'image_id', 'template_type','path'
    ];

    protected $appends = [
        'template_type_value',
    ];

    public function image()
    {
        return $this->belongsTo(Image::class, 'image_id', 'id');
    }

    public function getTemplateTypeValueAttribute()
    {
        return Arr::get(self::$templateTypeMap, $this->template_type, 'unknown');
    }

    public function children()
    {
        return $this->hasMany(PagesCategory::class, 'parent_id','id');
    }

    public function guardName()
    {
        return 'web';
    }
}
