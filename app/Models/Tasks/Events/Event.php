<?php

namespace App\Models\Tasks\Events;

use App\Models\BaseModel;
use App\Models\Comment\CommentAttachable;
use App\Models\File\FileAttachable;
use App\Models\Tasks\Sprints\Sprint;
use App\Models\Tasks\Task;
use App\Models\User;
use Carbon\Carbon;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\BelongsToMany;
use Illuminate\Database\Eloquent\SoftDeletes;

/**
 * @property integer $id
 * @property integer $user_id
 * @property integer $type
 * @property integer $is_all_day
 * @property integer $is_invite_others
 * @property integer $notification_type
 * @property integer $reply_type
 * @property integer $is_mon
 * @property integer $is_tue
 * @property integer $is_wed
 * @property integer $is_thur
 * @property integer $is_fri
 * @property integer $is_sat
 * @property integer $is_sun
 * @property string $title
 * @property string $description
 * @property string $location
 * @property Carbon $start_at
 * @property Carbon $time_start
 * @property Carbon $time_end
 * @property Carbon $created_at
 * @property ?Carbon $updated_at
 * @property ?Carbon $deleted_at
 *
 * @property User $user - создатель
 * @property User[] $users - участники
 * @property Sprint $sprint
 * @property Task $task
 */

/**
 * @OA\Schema(
 *     schema="EventIncomingData",
 *     title="Мероприятие - входящие данные",
 *     required={"title", "type", "start_at", "time_start", "time_end"},
 *     @OA\Property(
 *          description="Заголовок",
 *          property="title",
 *          type="string",
 *          example="saepe"
 *     ),
 *     @OA\Property(
 *          description="Описание",
 *          property="description",
 *          type="string",
 *          example="Alice's elbow was pressed so closely against her foot, that there was"
 *     ),
 *     @OA\Property(
 *          description="Тип (1 - Онлайн, 2 - Офлайн)",
 *          property="type",
 *          type="integer",
 *          example="1"
 *     ),
 *     @OA\Property(
 *          description="Локация",
 *          property="location",
 *          type="string",
 *          example="Кабинет 404"
 *     ),
 *     @OA\Property(
 *          description="Дата/время начала",
 *          property="start_at",
 *          type="DateTime",
 *          example="2022-11-29T14:17:21.000000Z"
 *     ),
 *     @OA\Property(
 *          description="Время начала",
 *          property="time_start",
 *          type="Time",
 *          example="14:17"
 *     ),
 *     @OA\Property(
 *          description="Время окончания",
 *          property="time_end",
 *          type="Time",
 *          example="14:17"
 *     ),
 *     @OA\Property(
 *          description="Весь день (0 - Нет, 1 - Да)",
 *          property="is_all_day",
 *          type="integer",
 *          example="1"
 *     ),
 *     @OA\Property(
 *          description="Участники могут приглашать других (0 - Нет, 1 - Да)",
 *          property="is_invite_others",
 *          type="integer",
 *          example="1"
 *     ),
 *     @OA\Property(
 *          description="Уведомления (1 - за 15 минут, 2 - за 30 минут, 3 - за 1 час)",
 *          property="notification_type",
 *          type="integer",
 *          example="1"
 *     ),
 *     @OA\Property(
 *          description="Повторять (1 - каждый день, 2 - каждую неделю, 3 - каждый месяц, 4 - каждый год)",
 *          property="reply_type",
 *          type="integer",
 *          example="1"
 *     ),
 *     @OA\Property(
 *          description="Повторять по пн. (0 - Нет, 1 - Да)",
 *          property="is_mon",
 *          type="integer",
 *          example="1"
 *     ),
 *     @OA\Property(
 *          description="Повторять по вт. (0 - Нет, 1 - Да)",
 *          property="is_tue",
 *          type="integer",
 *          example="1"
 *     ),
 *     @OA\Property(
 *          description="Повторять по ср. (0 - Нет, 1 - Да)",
 *          property="is_wed",
 *          type="integer",
 *          example="1"
 *     ),
 *     @OA\Property(
 *          description="Повторять по чт. (0 - Нет, 1 - Да)",
 *          property="is_thur",
 *          type="integer",
 *          example="1"
 *     ),
 *     @OA\Property(
 *          description="Повторять по пт. (0 - Нет, 1 - Да)",
 *          property="is_fri",
 *          type="integer",
 *          example="1"
 *     ),
 *     @OA\Property(
 *          description="Повторять по сб. (0 - Нет, 1 - Да)",
 *          property="is_sat",
 *          type="integer",
 *          example="1"
 *     ),
 *     @OA\Property(
 *          description="Повторять по вс. (0 - Нет, 1 - Да)",
 *          property="is_sun",
 *          type="integer",
 *          example="1"
 *     )
 * )
 * @OA\Schema(
 *     schema="EventInternalData",
 *     title="Мероприятие - внутренние данные",
 *     @OA\Property(
 *          description="ID",
 *          property="id",
 *          type="integer",
 *          example="1"
 *     ),
 * )
 * @OA\Schema(
 *     schema="EventRelatedData",
 *     title="Мероприятие - связанные данные",
 *     @OA\Property(
 *          description="Задача",
 *          property="task",
 *          type="object",
 *          ref="#/components/schemas/Task"
 *     ),
 *     @OA\Property(
 *          description="Спринт",
 *          property="sprint",
 *          type="object",
 *          ref="#/components/schemas/SprintShortlyResource"
 *     ),
 *     @OA\Property(
 *          description="Участники",
 *          property="members",
 *          type="array",
 *          @OA\Items(ref="#/components/schemas/UserShortlyResource")
 *     ),
 *     @OA\Property(
 *          description="Прикрепленные файлы",
 *          property="files",
 *          type="array",
 *          @OA\Items(ref="#/components/schemas/File")
 *     ),
 *     @OA\Property(
 *          description="Автор",
 *          property="user",
 *          type="object",
 *          ref="#/components/schemas/UserShortlyResource"
 *     ),
 * )
 * @OA\Schema(
 *     schema="Event",
 *     title="Мероприятие",
 *     allOf={
 *         @OA\Schema(ref="#/components/schemas/EventIncomingData"),
 *         @OA\Schema(ref="#/components/schemas/EventInternalData"),
 *         @OA\Schema(ref="#/components/schemas/EventRelatedData"),
 *     }
 * )
 */
class Event extends BaseModel
{
    use HasFactory, SoftDeletes, FileAttachable, CommentAttachable;

    public const TYPE_ONLINE = 1;
    public const TYPE_OFFLINE = 2;

    public const TYPES = [
        self::TYPE_ONLINE => 'Онлайн',
        self::TYPE_OFFLINE => 'Офлайн',
    ];

    public const IS_ALL_DAY_TRUE = 1;
    public const IS_ALL_DAY_FALSE = 0;

    public const IS_INVITE_OTHER_TRUE = 1;
    public const IS_INVITE_OTHER_FALSE = 0;

    public const REPLY_TYPE_EVERY_DAY = 1;
    public const REPLY_TYPE_EVERY_WEEK = 2;
    public const REPLY_TYPE_EVERY_MONTH = 3;
    public const REPLY_TYPE_EVERY_YEAR = 4;

    public const REPLY_TYPES = [
        self::REPLY_TYPE_EVERY_DAY,
        self::REPLY_TYPE_EVERY_WEEK,
        self::REPLY_TYPE_EVERY_MONTH,
        self::REPLY_TYPE_EVERY_YEAR,
    ];

    public const NOTIFICATION_TYPE_15_MIN = 1;
    public const NOTIFICATION_TYPE_30_MIN = 2;
    public const NOTIFICATION_TYPE_1_HOUR = 3;

    public const NOTIFICATION_TYPES = [
        self::NOTIFICATION_TYPE_15_MIN,
        self::NOTIFICATION_TYPE_30_MIN,
        self::NOTIFICATION_TYPE_1_HOUR,
    ];

    /**
     * @var string
     */
    protected $table = 'tasks_events';

    /**
     * The attributes that are mass assignable.
     *
     * @var array<int, string>
     */
    protected $fillable = [
        'title',
        'description',
        'type',
        'location',
        'start_at',
        'time_start',
        'time_end',
        'user_id',
        'is_all_day',
        'is_invite_others',
        'notification_type',
        'reply_type',
        'is_mon',
        'is_tue',
        'is_wed',
        'is_thur',
        'is_fri',
        'is_sat',
        'is_sun',
        'task_id',
        'sprint_id'
    ];

    /**
     * The attributes that should be hidden for serialization.
     *
     * @var array<int, string>
     */
    protected $hidden = [
        'user_id',
        'task_id',
        'sprint_id',
        'created_at',
        'updated_at',
        'deleted_at'
    ];

    /**
     * The attributes that should be cast.
     *
     * @var array
     */
    protected $casts = [
        'created_at' => 'datetime',
        'updated_at' => 'datetime',
        'deleted_at' => 'datetime',
        'start_at' => 'datetime',
        'time_start' => 'datetime',
        'time_end' => 'datetime',
    ];

    /**
     * @return \Illuminate\Database\Eloquent\Relations\BelongsTo
     */
    public function user():BelongsTo
    {
        return $this->belongsTo(User::class);
    }

    /**
     * @return \Illuminate\Database\Eloquent\Relations\BelongsToMany
     */
    public function users():BelongsToMany
    {
        return $this->belongsToMany(User::class, 'tasks_events_users_relations');
    }

    /**
     * @return \Illuminate\Database\Eloquent\Relations\BelongsTo
     */
    public function task()
    {
        return $this->belongsTo(Task::class);
    }

    /**
     * @return \Illuminate\Database\Eloquent\Relations\BelongsTo
     */
    public function sprint()
    {
        return $this->belongsTo(Sprint::class);
    }
}
