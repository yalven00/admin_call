<?php

namespace App\Models\Tasks\Sprints;

use App\Models\BaseModel;
use App\Models\Comment\Comment;
use App\Models\Comment\CommentAttachable;
use App\Models\Tasks\Events\Event;
use App\Models\Tasks\Performer;
use App\Models\Tasks\Task;
use App\Models\User;
use Carbon\Carbon;
use Illuminate\Database\Eloquent\Collection;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\SoftDeletes;
use Illuminate\Support\Facades\DB;

//TODO: нужна короткая схема tasks
/**
 * @property integer $id
 * @property integer $user_id
 * @property integer $super_task_id //главная задача
 * @property integer $status
 * @property integer $duration
 * @property integer $story_point_plan
 * @property integer $story_point_fact
 * @property integer $tasks_count
 * @property integer $tasks_done
 * @property string $title
 * @property string $description
 * @property Carbon $start_at
 * @property Carbon $expired_at
 * @property Carbon $created_at
 * @property ?Carbon $updated_at
 * @property ?Carbon $deleted_at
 *
 * @property User $user
 * @property Task[] $tasks
 * @property SprintPerformer[] $performers
 * @property Event[] $events
 * @property Comment[] $commentAttachment
 *
 * @OA\Schema(
 *     schema="SprintIncomingData",
 *     title="Спринт - входящие данные",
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
 *          description="Дата/время начала",
 *          property="start_at",
 *          type="DateTime",
 *          example="2022-11-29T14:17:21.000000Z"
 *     ),
 *     @OA\Property(
 *          description="Дата/время окончания",
 *          property="expired_at",
 *          type="DateTime",
 *          example="2022-12-02T14:17:21.000000Z"
 *     ),
 *     @OA\Property(
 *          description="Статус (1 - Черновик, 2 - Новая, 3 - В работе, 4 - Завершена)",
 *          property="status",
 *          type="integer",
 *          example="3"
 *     ),
 *     @OA\Property(
 *          description="Длительность (1 - 1 неделя, 2 - 2 недели, 3 - 4 недели, 4 - Пользовательская)",
 *          property="duration",
 *          type="integer",
 *          example="3"
 *     ),
 * )
 * @OA\Schema(
 *     schema="SprintInternalData",
 *     title="Спринт - внутренние данные",
 *     @OA\Property(
 *          description="ID",
 *          property="id",
 *          type="integer",
 *          example="1"
 *     ),
 *     @OA\Property(
 *         description="Стори поинты план",
 *         property="story_point_plan",
 *         type="integer",
 *         example="23",
 *     ),
 *     @OA\Property(
 *         description="Стори поинты факт",
 *         property="story_point_fact",
 *         type="integer",
 *         example="23",
 *     ),
 *     @OA\Property(
 *         description="Количество задач",
 *         property="tasks_count",
 *         type="integer",
 *         example="23",
 *     ),
 *     @OA\Property(
 *         description="Количество задач выполнено",
 *         property="tasks_done",
 *         type="integer",
 *         example="23",
 *     ),
 *     @OA\Property(
 *          description="Имя статуса",
 *          property="status_name",
 *          type="string",
 *          example="Не запущен"
 *     ),
 *     @OA\Property(
 *          description="Имя варианта длительности",
 *          property="duration_name",
 *          type="string",
 *          example="1 неделя"
 *     )
 * )
 * @OA\Schema(
 *     schema="SprintRelatedData",
 *     title="Спринт - связанные данные",
 *     @OA\Property(
 *          description="Главная задача",
 *          property="super_task",
 *          type="object",
 *          ref="#/components/schemas/Task"
 *     ),
 *     @OA\Property(
 *          description="События",
 *          property="events",
 *          type="array",
 *          @OA\Items(ref="#/components/schemas/Event")
 *     ),
 *     @OA\Property(
 *          description="Задачи",
 *          property="tasks",
 *          type="array",
 *          @OA\Items(ref="#/components/schemas/Task")
 *     ),
 *     @OA\Property(
 *          description="Создатель",
 *          property="user",
 *          type="object",
 *          ref="#/components/schemas/UserShortlyResource"
 *     )
 * )
 * @OA\Schema(
 *     schema="Sprint",
 *     title="Спринт",
 *     allOf={
 *         @OA\Schema(ref="#/components/schemas/SprintIncomingData"),
 *         @OA\Schema(ref="#/components/schemas/SprintInternalData"),
 *         @OA\Schema(ref="#/components/schemas/SprintRelatedData"),
 *         @OA\Schema(ref="#/components/schemas/SprintPerformers")
 *     }
 * )
 */
class Sprint extends BaseModel
{
    use HasFactory, CommentAttachable, SoftDeletes;

    protected $table = 'tasks_sprints';

    public const STATUS_NOT_RUNNING = 1;
    public const STATUS_IN_WORK = 2;
    public const STATUS_DONE = 3;

    public const STATUSES = [
        self::STATUS_NOT_RUNNING => 'Не запущен',
        self::STATUS_IN_WORK => 'В работе',
        self::STATUS_DONE => 'Завершена',
    ];

    public const DURATION_WEEK = 1;
    public const DURATION_2_WEEK = 2;
    public const DURATION_4_WEEK = 3;
    public const DURATION_USER = 4;

    public const DURATIONS = [
        self::DURATION_WEEK => '1 неделя',
        self::DURATION_2_WEEK => '2 недели',
        self::DURATION_4_WEEK => '4 недели',
        self::DURATION_USER => 'Пользовательская',
    ];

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
        'duration',
        'start_at',
        'expired_at',
        'super_task_id',
    ];

    /**
     * The attributes that should be hidden for serialization.
     *
     * @var array<int, string>
     */
    protected $hidden = [
        'user_id',
        'super_task_id',
        'deleted_at',
        'created_at',
        'updated_at'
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
        'expired_at' => 'datetime',
        'start_at' => 'datetime',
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
    public function superTask()
    {
        return $this->belongsTo(Task::class, 'super_task_id', 'id');
    }

    public function tasks()
    {
        return $this->belongsToMany(Task::class, 'tasks_sprints_relations');
    }

    /**
     * @return \Illuminate\Database\Eloquent\Relations\HasMany
     */
    public function sprintPerformers()
    {
        return $this->hasMany(SprintPerformer::class);
    }

    /**
     * @return \Illuminate\Database\Eloquent\Relations\HasMany
     */
    public function events()
    {
        return $this->hasMany(Event::class);
    }

    /**
     * В спринт можно добавить своих исполнителей, при этом там есть все исполнители из задач
     * @return \Illuminate\Database\Eloquent\Collection
     */
    public function getPerformersQuery($role): Collection
    {
        //Исполнители из задач
        $performersFromTasks = User::query()
            ->distinct('users.id')
            ->select('users.*')
            ->join('tasks_performers', 'users.id', '=', 'tasks_performers.user_id')
            ->join('tasks_sprints_relations', 'tasks_sprints_relations.task_id', '=', 'tasks_performers.task_id')
            ->where('tasks_sprints_relations.sprint_id', $this->id)
            ->where('role', $role)->get();

        $performersFromSprints = User::query()
            ->distinct('users.id')
            ->select('users.*')
            ->join('tasks_sprints_performers', 'users.id', '=', 'tasks_sprints_performers.user_id')
            ->where('tasks_sprints_performers.sprint_id', "=", $this->id)
            ->where('tasks_sprints_performers.role', "=", $role)->get();

        return $performersFromTasks->merge($performersFromSprints)->unique();
    }

    public function executors()
    {
        return $this->getPerformersQuery(Performer::ROLE_EXECUTOR);
    }

    public function responsible()
    {
        return $this->getPerformersQuery(Performer::ROLE_RESPONSIBLE);
    }

    public function observers()
    {
        return $this->getPerformersQuery(Performer::ROLE_OBSERVER);
    }

    /**
     * @param \Illuminate\Database\Eloquent\Builder $query
     * @return \Illuminate\Database\Eloquent\Builder
     */
    public function scopeActived($query)
    {
        return $query->where('status', self::STATUS_IN_WORK);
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
    public function getDurationName(): string
    {
        return self::DURATIONS[$this->duration] ?? '';
    }

    public function setDurationAttribute($value)
    {
        $this->attributes['duration'] = $value;
        $this->attributes['story_point_plan'] = $this->getStoryPointPlan();
    }

    /**
     * @return bool
     */
    public function isUnfinishedTasks(): bool
    {
        return $this->tasks_count !== $this->tasks_done;
    }

    /**
     * Получить кол-во стори-поинтов от плана
     * @return float|int
     */
    public function getStoryPointPlan()
    {
        switch ($this->duration) {
            case self::DURATION_WEEK:
                return 5 * 8;
            case self::DURATION_2_WEEK:
                return (5 * 8) * 2;
            case self::DURATION_4_WEEK:
                return (5 * 8) * 4;
            case self::DURATION_USER:
                return $this->start_at->diff($this->expired_at)->days * 8;
            default:
                return 0;
        }
    }

    /**
     * Получить кол-во дней по статусу duration
     * @return float|int
     */
    public function getDaysByDuration()
    {
        switch ($this->duration) {
            case self::DURATION_WEEK:
                return 7;
            case self::DURATION_2_WEEK:
                return 7 * 2;
            case self::DURATION_4_WEEK:
                return 7 * 4;
            case self::DURATION_USER:
                return $this->start_at->diff($this->expired_at)->days;
            default:
                return 0;
        }
    }

    public function reCount(): self
    {
        $sql = <<<SQL
UPDATE dls.tasks_sprints
SET tasks_count=coalesce(data.tasks_count, 0),
    tasks_done=coalesce(data.tasks_done, 0),
    story_point_plan=coalesce(data.story_point_plan, 0),
    story_point_fact=coalesce(data.story_point_fact, 0)
FROM (
SELECT s.id AS sprint_id,
             (
             SELECT COUNT(task_id)
              FROM dls.tasks_sprints_relations AS tsr
              INNER JOIN dls.tasks t on t.id = tsr.task_id
              WHERE sprint_id = s.id AND t.deleted_at IS NULL
              ) AS tasks_count,
             (
             SELECT COUNT(task_id)
              FROM dls.tasks_sprints_relations AS tsr
              INNER JOIN dls.tasks t on t.id = tsr.task_id
              WHERE sprint_id = s.id AND t.status = :status_done AND t.deleted_at IS NULL
             ) AS tasks_done,
             (
             CASE
                  WHEN (s.duration = :duration_1_week) THEN 40
                  WHEN (s.duration = :duration_2_week) THEN 80
                  WHEN (s.duration = :duration_4_week) THEN 160
                  ELSE :duration_user_result
                 END
             ) AS story_point_plan,
             (
             SELECT
                SUM(t.story_points)
              FROM dls.tasks_sprints_relations AS tsr
              INNER JOIN dls.tasks t on t.id = tsr.task_id
              WHERE sprint_id = s.id AND t.deleted_at IS NULL -- AND t.status = :status_done
              ) AS story_point_fact
FROM dls.tasks_sprints AS s) AS data
WHERE tasks_sprints.id = data.sprint_id AND tasks_sprints.id = :id;
SQL;

        DB::statement($sql, [
            ':id' => $this->id,
            ':status_done' => Task::STATUS_DONE,
            ':duration_1_week' => self::DURATION_WEEK,
            ':duration_2_week' => self::DURATION_2_WEEK,
            ':duration_4_week' => self::DURATION_4_WEEK,
            ':duration_user_result' => $this->getStoryPointPlan(),
        ]);

        return $this;
    }

}
