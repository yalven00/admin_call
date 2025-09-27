<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class PagesParents extends Model
{
    protected $guarded = [''];
    protected $primaryKey = "page_id";
    public $timestamps = false;
}
