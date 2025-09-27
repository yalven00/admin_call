<?php

namespace App\Models\Tasks\Sprints;

use App\Models\BaseModel;
use App\Models\User;
use Carbon\Carbon;
use Illuminate\Database\Eloquent\Factories\HasFactory;

/**
 * @property integer $id
 * @property integer $user_id
 * @property integer $sprint_id
 * @property integer $role
 * @property Carbon $created_at
 * @property ?Carbon $updated_at
 *
 * @property User $user
 */

/**
 * @OA\Schema(
 *     schema="SprintPerformer",
 *     title="Исполнитель",
 *     @OA\Property(
 *          description="ID спринта",
 *          property="sprint_id",
 *          type="int",
 *          example="1"
 *     ),
 *     @OA\Property(
 *          description="ID пользователя",
 *          property="user_id",
 *          type="int",
 *          example="1"
 *     ),
 *     @OA\Property(
 *          description="Роль (0 - Просмотр, 1 - Исполнитель, 2 - Автор, 3 - Ответственный, 4 - Наблюдатель)",
 *          property="role",
 *          type="int",
 *          example="1"
 *     ),
 * )
 * @OA\Schema(
 *     schema="SprintPerformers",
 *     title="Состав команды",
 *     @OA\Property(
 *         description="Исполнители",
 *         property="perfomers",
 *         type="object",
 *         @OA\Property(
 *              description="Исполнители",
 *              property="executors",
 *              type="array",
 *              @OA\Items(ref="#/components/schemas/UserShortlyResource")
 *         ),
 *         @OA\Property(
 *              description="Ответственные",
 *              property="responsible",
 *              type="array",
 *              @OA\Items(ref="#/components/schemas/UserShortlyResource")
 *         ),
 *         @OA\Property(
 *              description="Наблюдатели",
 *              property="observers",
 *              type="array",
 *              @OA\Items(ref="#/components/schemas/UserShortlyResource")
 *         ),
 *     ),
 * )
 */
class SprintPerformer extends BaseModel
{
    use HasFactory;

    protected $table = 'tasks_sprints_performers';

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
        'sprint_id',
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
    public function sprint()
    {
        return $this->belongsTo(Sprint::class);
    }
}
