<?php

namespace App\Models\Todo;


use App\Models\BaseModel;
use App\Models\User;
use Carbon\Carbon;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\SoftDeletes;
use Illuminate\Support\Str;
use Kalnoy\Nestedset\NodeTrait;


/**
 * @property integer $id
 * @property integer $user_id
 * @property integer $status
 * @property string $title
 * @property string $tag
 * @property string $slug
 * @property string $description
 * @property Carbon $start_period
 * @property Carbon $end_period
 * @property Carbon $created_at
 * @property Carbon $updated_at
 * @property Carbon $deleted_at
 * @property Carbon $updated_at
 * @property Carbon $expired_at
 * @property tynint $is_expired
 * @property boolean $is_daily_reminder
 * @property boolean $is_weekly_reminder
 * @property boolean $is_monthly_reminder
 * @property User $user
 */



/**
 * @OA\Schema(
 *     schema="Todo",
 *     title="Дело",
 *     @OA\Property(
 *          description="ID",
 *          property="id",
 *          type="int",
 *          example="1"
 *     ),
 * 
 *     @OA\Property(
 *          description="ID Пользователя",
 *          property="user_id",
 *          type="int",
 *          example="1"
 *     ),
 * 
 *     @OA\Property(
 *          description="Дата/время создания",
 *          property="created_at",
 *          type="DateTime",
 *          example="2022-11-29T14:17:21.000000Z"
 *     ),
 * 
 *     @OA\Property(
 *          description="Дата/время изменения",
 *          property="updated_at",
 *          type="DateTime",
 *          example="2022-12-29T14:17:21.000000Z"
 *     ),
 * 
 *     @OA\Property(
 *          description="Дата/время окончания",
 *          property="expired_at",
 *          type="DateTime",
 *          example="2023-01-29T14:17:21.000000Z"
 *     ),
 * 
 *     @OA\Property(
 *          description="Дата/время удаления",
 *          property="deleted_at",
 *          type="DateTime",
 *          example="2023-01-29T14:17:21.000000Z"
 *     ),
 *  
 *     @OA\Property(
 *          description="Статус (1 -В работе, 0 - Завершенo)",
 *          property="status",
 *          type="int",
 *          example="4"
 *     ),
 *     @OA\Property(
 *          description="Окончено",
 *          property="is_expired",
 *          type="tinyinteger",
 *          example="2"
 *     ),
 * 
 *     @OA\Property(
 *          description="Включение ежедневного напоминания",
 *          property="is_daily_reminder",
 *          type="tinyinteger",
 *          example="0"
 *     ),
 *   
 *     @OA\Property(
 *          description="Включение еженедельного напоминания",
 *          property="is_weekly_reminder",
 *          type="tinyinteger",
 *          example="0"
 *     ),
 *   
 * 
 *     @OA\Property(
 *          description="Включение ежемесячного напоминания",
 *          property="is_monthly_reminder",
 *          type="tinyinteger",
 *          example="1"
 *     ),
 * 
 *
 *     @OA\Property(
 *          description="Заголовок",
 *          property="title",
 *          type="string",
 *          example="Aspernatur ut repellat enim ut quidem"
 *     ),
*  
 *     @OA\Property(
 *          description="Описание",
 *          property="description",
 *          type="string",
 *          example="Time, and round goes the clock in a VERY good opportunity for showing off her head!'"
 *     ),
 *   
 *     @OA\Property(
 *         description="Символьный код",
 *         property="slug",
 *         type="string",
 *         example="aspernatur-ut-repellat-enim-ut-quidem",
 *         @OA\Items(ref="#/components/schemas/Slug")
 *     ),
 * 
 *     @OA\Property(
 *          description="Дата/время начала дела",
 *          property="start_period",
 *          type="DateTime",
 *          example="2023-01-10T14:17:21.000000Z"
 *     ),
 * 
 *      @OA\Property(
 *          description="Дата/время окончание дела",
 *          property="end_period",
 *          type="DateTime",
 *          example="2023-01-10T14:17:21.000000Z"
 *     ),
 *   
 * 
 *     @OA\Property(
 *          description="Тэги",
 *          property="tags",
 *          type="array",
 *          @OA\Items(ref="#/components/schemas/Tag")
 *     ),
 *  
 *
 *     @OA\Property(
 *          description="Автор",
 *          property="user",
 *          type="object",
 *          ref="#/components/schemas/User"
 *     ),
 * )
 */
class Todo extends BaseModel
{
    use SoftDeletes,  HasFactory;

    protected $table = "todos";

 /**
     constant status value: 1 equal active/open
     constant status value: 0 equal closed
 */
    public const STATUS_IN_WORK = 1;
    public const STATUS_DONE = 0;

    public const STATUSES = [
        self::STATUS_IN_WORK => 'Активна',
        self::STATUS_DONE => 'Завершена',
    ];
  /**
     * The attributes that are mass assignable.
     *
     * @var array<int, string>
     */
    /**
     * @var int
     */
    protected $fillable = [
        'slug',
        'user_id',
        'title',
        'description',
        'tag',
        'start_period',
        'end_period',
        'created_at',
        'deleted_at',
        'expired_at',
        'status',
        'is_expired',
    ];
    /**
     * The attributes that should be hidden for serialization.
     *
     * @var array<int, string>
     */
    protected $hidden = [
        'user_id',
        'deleted_at',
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
        'start_period' => 'datetime',
        'end_period' => 'datetime',
        'status' => 'tynyint',
    ];
    /**
     * @return \Illuminate\Database\Eloquent\Relations\BelongsTo
     */
    public function user()
    {
        return $this->belongsTo(User::class);
    }
    /**
     * @return \Illuminate\Database\Eloquent\Relations\BelongsToMany
     */
    public function slugs()
    {
        return $this->belongsToMany(Slug::class);
    }
    /**
     * @return \Illuminate\Database\Eloquent\Relations\BelongsToMany
     */
    public function tags()
    {
        return $this->belongsToMany(Tag::class);
    }
    /**
     * @return string
     */
    public function getStatusName(): string
    {
        return self::STATUSES[$this->status] ?? '';
    }
    /**
     * @return string
     */
    public function setTitleAttribute($value)
    {
        $this->attributes['title'] = $value;
        $this->attributes['slug'] = Str::slug($value);
    }
}
