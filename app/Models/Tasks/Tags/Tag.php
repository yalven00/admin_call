<?php

namespace App\Models\Tasks\Tags;

use App\Models\BaseModel;
use App\Models\User;
use Carbon\Carbon;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\SoftDeletes;

/**
 * @property integer $id
 * @property integer $user_id
 * @property integer $status
 * @property string $title
 * @property ?string $description
 * @property Carbon $created_at
 * @property ?Carbon $updated_at
 * @property ?Carbon $deleted_at
 *
 * @property User $user
 */

/**
 * @OA\Schema(
 *     schema="Tag",
 *     title="Тэг",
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
 *          description="Дата/время пометки на удаление",
 *          property="deleted_at",
 *          type="DateTime",
 *          example=""
 *     ),
 *     @OA\Property(
 *          description="ID пользователя",
 *          property="user_id",
 *          type="integer",
 *          example="1"
 *     ),
 *     @OA\Property(
 *          description="Статус (1 - активет, 2 - не активен)",
 *          property="status",
 *          type="integer",
 *          example="1"
 *     ),
 *     @OA\Property(
 *          description="Заголовок",
 *          property="title",
 *          type="string",
 *          example="Срочно"
 *     ),
 *     @OA\Property(
 *          description="Описание",
 *          property="description",
 *          type="string",
 *          example="Очень срочно, нужно было вчера"
 *     ),
 * )
 */
class Tag extends BaseModel
{
    use HasFactory, SoftDeletes;

    public const STATUSES = [
        self::STATUS_ACTIVE,
        self::STATUS_DISABLED,
    ];

    public const STATUS_ACTIVE = 1;
    public const STATUS_DISABLED = 2;

    protected $table = 'tasks_tags';

    /**
     * The attributes that are mass assignable.
     *
     * @var array<int, string>
     */
    protected $fillable = [
        'user_id',
        'title',
        'status',
        'description',
        'created_at',
        'expired_at',
//        'deleted_at',
    ];

    /**
     * The attributes that should be hidden for serialization.
     *
     * @var array<int, string>
     */
    protected $hidden = [
        'id',
        'user_id',
        'deleted_at'
    ];

    /**
     * The attributes that should be cast.
     *
     * @var array
     */
    protected $casts = [
        'created_at' => 'datetime',
        'expired_at' => 'datetime',
        'deleted_at' => 'datetime',
    ];

    /**
     * @return \Illuminate\Database\Eloquent\Relations\BelongsTo
     */
    public function user()
    {
        return $this->belongsTo(User::class);
    }
}
