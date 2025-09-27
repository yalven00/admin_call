<?php

namespace App\Models\Tasks;

use App\Models\BaseModel;
use App\Models\User;
use Carbon\Carbon;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\SoftDeletes;

/**
 * @property integer $id
 * @property integer $user_id
 * @property integer $task_id
 * @property string $title
 * @property array $template
 * @property Carbon $created_at
 * @property ?Carbon $updated_at
 *
 * @property User $user
 * @property Task $task
 *
 * @OA\Schema(
 *     schema="Template",
 *     title="Template",
 *     @OA\Property(
 *          description="ID",
 *          property="id",
 *          type="integer",
 *          example="1"
 *     ),
 *     @OA\Property(
 *          description="Дата/время создания",
 *          property="created_at",
 *          type="DateTime",
 *          example="2022-11-29T14:17:21.000000Z"
 *     ),
 *     @OA\Property(
 *          description="Дата/время изменения",
 *          property="updated_at",
 *          type="DateTime",
 *          example="2022-12-29T14:17:21.000000Z"
 *     ),
 *     @OA\Property(
 *          description="ID задачи",
 *          property="task_id",
 *          type="integer",
 *          example="1"
 *     ),
 *     @OA\Property(
 *          description="ID пользователя",
 *          property="user_id",
 *          type="integer",
 *          example="1"
 *     ),
 *     @OA\Property(
 *          description="Состав шаблона",
 *          property="template",
 *          type="json",
 *          example="{}"
 *     ),
 * )
 */
class Template extends BaseModel
{
    //use SoftDeletes;

    protected $table = 'tasks_templates';

    /**
     * The attributes that are mass assignable.
     *
     * @var array<int, string>
     */
    protected $fillable = [
        'task_id',
        'user_id',
        //'history_data',
        //'title',
        'template',
    ];

    /**
     * The attributes that should be cast to native types.
     *
     * @var array
     */
//    protected $casts = [
//        'history_data' => 'array',
//    ];

    /**
     * The attributes that should be hidden for serialization.
     *
     * @var array<int, string>
     */
    protected $hidden = [
    ];

    /**
     * @return \Illuminate\Database\Eloquent\Relations\BelongsTo
     */
    public function user()
    {
        return $this->belongsTo(User::class);
    }

    /**
     * @return \Illuminate\Database\Eloquent\Relations\BelongsTo
     */
    public function task()
    {
        return $this->belongsTo(Task::class);
    }
}
