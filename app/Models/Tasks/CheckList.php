<?php

namespace App\Models\Tasks;

use App\Models\BaseModel;
use App\Models\User;
use Carbon\Carbon;
use Illuminate\Database\Eloquent\SoftDeletes;

/**
 * @property integer $id
 * @property integer $user_id
 * @property integer $task_id
 * @property integer $is_checked
 * @property string $name
 * @property Carbon $created_at
 * @property ?Carbon $updated_at
 * @property ?Carbon $deleted_at
 *
 * @property User $user
 */

/**
 * @OA\Schema(
 *     schema="CheckList",
 *     title="Чеклист",
 *     @OA\Property(
 *          description="ID задачи",
 *          property="task_id",
 *          type="integer",
 *          example="166"
 *     ),
 *     @OA\Property(
 *          description="Отмечен",
 *          property="is_checked",
 *          type="boolean",
 *          example="false"
 *     ),
 *     @OA\Property(
 *          description="Текст",
 *          property="name",
 *          type="string",
 *          example="Полить цветы"
 *     ),
 * )
 */
class CheckList extends BaseModel
{
    use SoftDeletes;

    protected $table = 'tasks_check_list';


    /**
     * The attributes that are mass assignable.
     *
     * @var array<int, string>
     */
    protected $fillable = [
        'task_id',
        'user_id',
        'is_checked',
        'name',
    ];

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
