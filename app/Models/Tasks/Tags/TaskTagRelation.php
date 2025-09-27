<?php

namespace App\Models\Tasks\Tags;

use App\Models\BaseModel;
use Carbon\Carbon;

/**
 * @property integer $id
 * @property integer $tag_id
 * @property integer $task_id
 * @property Carbon $created_at
 * @property ?Carbon $updated_at
 */

class TaskTagRelation extends BaseModel
{
    protected $table = 'tasks_tags_relations';

    /**
     * The attributes that are mass assignable.
     *
     * @var array<int, string>
     */
    protected $fillable = [
        'tag_id',
        'task_id',
        'created_at',
    ];

    /**
     * The attributes that should be hidden for serialization.
     *
     * @var array<int, string>
     */
    protected $hidden = [
        'id',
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
