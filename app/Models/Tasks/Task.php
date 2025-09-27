<?php

namespace App\Models\Tasks;

use App\Models\File\File;
use App\Models\File\FileAttachable;
use App\Models\File\Attachment;
use App\Models\BaseModel;
use App\Models\Comment\Comment;
use App\Models\Comment\CommentAttachable;
use App\Models\Tasks\Events\Event;
use App\Models\Tasks\Sprints\Sprint;
use App\Models\Tasks\Tags\Tag;
use App\Models\Tasks\Traits\TTaskHistoryActions;
use App\Models\Tasks\Traits\TTaskPermissions;
use App\Models\User;
use Carbon\Carbon;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\SoftDeletes;
use Illuminate\Support\Str;
use Kalnoy\Nestedset\NodeTrait;

/**
 * @OA\Schema(
 *     schema="Task",
 *     title="Задача",
 *     @OA\Property(
 *          description="ID",
 *          property="id",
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
 *          description="Дата/время окончания (дедлайн)",
 *          property="expired_at",
 *          type="DateTime",
 *          example="2023-01-29T14:17:21.000000Z"
 *     ),
 *     @OA\Property(
 *          description="Дата/время удаления",
 *          property="deleted_at",
 *          type="DateTime",
 *          example="2023-01-29T14:17:21.000000Z"
 *     ),
 *     @OA\Property(
 *          description="Тип (1 - задача, 2 - документ)",
 *          property="type",
 *          type="integer",
 *          example="1"
 *     ),
 *     @OA\Property(
 *          description="Статус (1 - Черновик, 2 - В очереди, 3 - В работе, 4 - Завершена)",
 *          property="status",
 *          type="integer",
 *          example="4"
 *     ),
 *     @OA\Property(
 *          description="Приоритет (1 - Низкий, 2 - Средний, 3 - Высокий)",
 *          property="priority",
 *          type="integer",
 *          example="2"
 *     ),
 *     @OA\Property(
 *          description="Количество дочерних задач (прямые наследники без вложенностей)",
 *          property="count_sub_tasks",
 *          type="integer",
 *          example="20"
 *     ),
 *     @OA\Property(
 *          description="Количество прикрепленных файлов",
 *          property="count_files",
 *          type="integer",
 *          example="20"
 *     ),
 *     @OA\Property(
 *          description="Заголовок",
 *          property="title",
 *          type="string",
 *          example="Aspernatur ut repellat enim ut quidem"
 *     ),
*     @OA\Property(
 *          description="ID родительской задачи",
 *          property="parent_id",
 *          type="integer",
 *          example="1"
 *     ),
 *     @OA\Property(
 *          description="Описание",
 *          property="description",
 *          type="string",
 *          example="Time, and round goes the clock in a VERY good opportunity for showing off her head!' about once in a ring, and begged the Mouse with an M?' said Alice. 'Then you shouldn't talk,' said the Lory."
 *     ),
 *     @OA\Property(
 *         description="Связь с соощением из чата, из которого создана задача",
 *         property="chat_comment_id",
 *         type="integer",
 *         example="21",
 *     ),
 *     @OA\Property(
 *         description="Id шаблона",
 *         property="template_id",
 *         type="integer",
 *         example="23",
 *     ),
 *     @OA\Property(
 *         description="Стори поинты",
 *         property="story_points",
 *         type="integer",
 *         example="23",
 *     ),
 *     @OA\Property(
 *         description="Символьный код",
 *         property="slug",
 *         type="string",
 *         example="aspernatur-ut-repellat-enim-ut-quidem",
 *     ),
 *     @OA\Property(
 *          description="Дата/время начала работы",
 *          property="start_at",
 *          type="DateTime",
 *          example="2023-01-10T14:17:21.000000Z"
 *     ),
 *     @OA\Property(
 *          description="Длительность (1 - 1 неделя, 2 - 2 недели, 3 - 4 недели, 4 - Пользовательская)",
 *          property="duration",
 *          type="integer",
 *          example="1"
 *     ),
 *     @OA\Property(
 *          description="Прикрепленные файлы",
 *          property="files",
 *          type="array",
 *          @OA\Items(ref="#/components/schemas/File")
 *     ),
 *     @OA\Property(
 *          description="Связанные спринты",
 *          property="sprints",
 *          type="array",
 *          @OA\Items(ref="#/components/schemas/Sprint")
 *     ),
 *     @OA\Property(
 *          description="Чеклист",
 *          property="checklist",
 *          type="array",
 *          @OA\Items(ref="#/components/schemas/CheckList")
 *     ),
 *     @OA\Property(
 *          description="Комментарии",
 *          property="comments",
 *          type="array",
 *          @OA\Items(ref="#/components/schemas/Comment")
 *     ),
 *     @OA\Property(
 *          description="События",
 *          property="events",
 *          type="array",
 *          @OA\Items(ref="#/components/schemas/Event")
 *     ),
 *     @OA\Property(
 *          description="Тэги",
 *          property="tags",
 *          type="array",
 *          @OA\Items(ref="#/components/schemas/Tag")
 *     ),
 *     @OA\Property(
 *          description="Исполнители",
 *          property="performers",
 *          type="array",
 *          @OA\Items(ref="#/components/schemas/Performer")
 *     ),
 *     @OA\Property(
 *          description="История",
 *          property="histories",
 *          type="array",
 *          @OA\Items(ref="#/components/schemas/History")
 *     ),
 *     @OA\Property(
 *          description="Шаблон",
 *          property="template",
 *          type="object",
 *          ref="#/components/schemas/Template"
 *     ),
 *     @OA\Property(
 *          description="Создатель",
 *          property="user",
 *          type="object",
 *          ref="#/components/schemas/User"
 *     ),
 * )
 */
class Task extends BaseModel
{
    use NodeTrait, SoftDeletes, TTaskHistoryActions, HasFactory, FileAttachable, CommentAttachable, TTaskPermissions;

    public const TYPE_TASK = 1;
    public const TYPE_DOCUMENT_FLOW = 2;

    public const TYPES = [
        self::TYPE_TASK,
        self::TYPE_DOCUMENT_FLOW,
    ];

    public const STATUS_DRAFT = 1;
    public const STATUS_NEW = 2;
    public const STATUS_IN_WORK = 3;
    public const STATUS_DONE = 4;

    public const STATUSES = [
        self::STATUS_DRAFT => 'Черновик',
        self::STATUS_NEW => 'В очереди',
        self::STATUS_IN_WORK => 'В работе',
        self::STATUS_DONE => 'Завершена',
    ];

    public const PRIORITY_LOW = 1;
    public const PRIORITY_MEDIUM = 2;
    public const PRIORITY_HIGH = 3;

    public const PRIORITIES = [
        self::PRIORITY_LOW => 'Низкий',
        self::PRIORITY_MEDIUM => 'Средний',
        self::PRIORITY_HIGH => 'Высокий',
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
        'user_id',
//        'slug',
        'type',
        'status',
        'story_points',
        'priority',
        'count_sub_tasks',
        'count_files',
        'title',
        'description',
        '_lft',
        '_rgt',
        'parent_id',
        'template_id',
        'created_at',
        'expired_at',
        'deleted_at',
        'start_at',
        'duration',
    ];

    /**
     * The attributes that should be hidden for serialization.
     *
     * @var array<int, string>
     */
    protected $hidden = [
//        'id',
        'user_id',
        'deleted_at',
        '_lft',
        '_rgt',
        'parent_id',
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
        'start_at' => 'datetime',
    ];

    public static function boot()
    {
        parent::boot();

        self::created(function (self $task) {
            $task->addToHistoryCreatedTask();
        });

        self::updated(function (self $task) {
            if (auth()->user()) {
                $task->addToHistoryUpdatedTask(auth()->user());
            }
        });

        self::deleted(function (self $task) {
            if (auth()->user()) {
                $task->addToHistoryDeletedTask(auth()->user());
            }
        });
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
    public function template()
    {
        return $this->belongsTo(Template::class);
    }

    /**
     * @return \Illuminate\Database\Eloquent\Relations\BelongsToMany
     */
    public function tags()
    {
        return $this->belongsToMany(Tag::class, 'tasks_tags_relations');
    }

    /**
     * @return \Illuminate\Database\Eloquent\Relations\HasOne
     */
    public function currentSprint()
    {
        return $this->hasOne(Sprint::class, 'id', 'super_task_id');
    }

    /**
     * @return \Illuminate\Database\Eloquent\Relations\BelongsToMany
     */
    public function sprints()
    {
        return $this->belongsToMany(Sprint::class, 'tasks_sprints_relations');
    }

    /**
     * @return \Illuminate\Database\Eloquent\Relations\HasMany
     */
    public function events()
    {
        return $this->hasMany(Event::class);
    }

    /**
     * @return \Illuminate\Database\Eloquent\Relations\HasMany
     */
    public function performers()
    {
        return $this->hasMany(Performer::class);
    }

    /**
     * @return \Illuminate\Database\Eloquent\Relations\HasMany
     */
    public function histories()
    {
        return $this->hasMany(History::class)->oldest();
    }

    /**
     * @return \Illuminate\Database\Eloquent\Relations\HasMany
     */
    public function checklist()
    {
        return $this->hasMany(CheckList::class)->oldest();
    }

    /**
     * @param int $userId
     * @return array
     */
    public function getRolesByUserId(int $userId):array
    {
        return $this->performers()
            ->author($userId)
            ->pluck('role')
            ->toArray();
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
    public function getPriorityName(): string
    {
        return self::PRIORITIES[$this->priority] ?? '';
    }

    public function setTitleAttribute($value)
    {
        $this->attributes['title'] = $value;
        $this->attributes['slug'] = Str::slug($value);// todo substr length web url ?
    }
}
