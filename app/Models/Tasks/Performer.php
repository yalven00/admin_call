<?php

namespace App\Models\Tasks;

use App\Models\BaseModel;
use App\Models\User;
use Carbon\Carbon;
use Illuminate\Database\Eloquent\Factories\HasFactory;

/**
 * @property integer $id
 * @property integer $user_id
 * @property integer $task_id
 * @property integer $role
 * @property Carbon $created_at
 * @property ?Carbon $updated_at
 *
 * @property User $user
 */

/**
 * @OA\Schema(
 *     schema="Performer",
 *     title="Исполнитель",
 *     @OA\Property(
 *          description="id",
 *          property="id",
 *          type="integer",
 *          example="16"
 *     ),
 *     @OA\Property(
 *          description="Дата/время создания",
 *          property="created_at",
 *          type="DateTime",
 *          example="2022-12-02T15:22:44.000000Z"
 *     ),
 *     @OA\Property(
 *          description="Дата/время изменения",
 *          property="updated_at",
 *          type="DateTime",
 *          example=""
 *     ),
 *     @OA\Property(
 *          description="ID задачи",
 *          property="task_id",
 *          type="integer",
 *          example="166"
 *     ),
 *     @OA\Property(
 *          description="ID пользователя",
 *          property="user_id",
 *          type="integer",
 *          example="1"
 *     ),
 *     @OA\Property(
 *          description="Роль (0 - Просмотр, 1 - Исполнитель, 2 - Автор, 3 - Ответственный, 4 - Наблюдатель)",
 *          property="role",
 *          type="integer",
 *          example="1"
 *     ),
 * )
 */
class Performer extends BaseModel
{
    use HasFactory;

    protected $table = 'tasks_performers';

    public const ROLE_ONLY_VIEW = 0;
    public const ROLE_EXECUTOR = 1;
    public const ROLE_AUTHOR = 2; //todo user_id ? но возможно будет нужно переназначить на другого, тогда performers!, уточнить?
    public const ROLE_RESPONSIBLE = 3;
    public const ROLE_OBSERVER = 4;

    public const ROLES = [
        self::ROLE_ONLY_VIEW => 'Просмотр',
        self::ROLE_EXECUTOR => 'Исполнитель',
        self::ROLE_AUTHOR => 'Автор',
        self::ROLE_RESPONSIBLE => 'Ответственный',
        self::ROLE_OBSERVER => 'Наблюдатель',
    ];

    /**
     * The attributes that are mass assignable.
     *
     * @var array<int, string>
     */
    protected $fillable = [
        'role',
        'task_id',
        'user_id',
    ];

    /**
     * The attributes that should be hidden for serialization.
     *
     * @var array<int, string>
     */
    protected $hidden = [
    ];

    public static function getRoleNameByCode(int $role): string
    {
        return self::ROLES[$role] ?? '';
    }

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
