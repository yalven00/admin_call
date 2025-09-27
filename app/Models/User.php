<?php

namespace App\Models;

use App\Models\Calls\Call;
use App\Models\Tasks\Events\Event;
use App\Models\Tasks\Sprints\Sprint;
use App\Models\Users\Contact;
use App\Models\Calls\CallSipUser;
use App\Models\Tasks\Task;
use Carbon\Carbon;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Relations\BelongsToMany;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\SoftDeletes;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Laravel\Sanctum\HasApiTokens;
use Tymon\JWTAuth\Contracts\JWTSubject;
use Spatie\Permission\Traits\HasRoles;
use App\Services\Asterisk\AsteriskService;

/**
 * @property integer $id
 * @property string $name
 * @property string $email
 * @property integer $email_verified_at
 * @property string $number
 * @property integer $blocked
 * @property string $position
 * @property string $department
 * @property string $snils
 * @property string $first_name
 * @property string $second_name
 * @property string $last_name
 * @property string $matrix_user
 * @property string $matrix_token
 * @property string $matrix_device
 * @property string $matrix_password
 * @property Carbon $created_at
 * @property ?Carbon $updated_at
 * @property ?Carbon $deleted_at
 */

/**
 * @OA\Schema(
 *     schema="User",
 *     title="Пользователь",
 *     @OA\Property(
 *          description="ID",
 *          property="id",
 *          type="integer",
 *          example="3"
 *     ),
 *     @OA\Property(
 *          description="Полное имя (ФИО)",
 *          property="name",
 *          type="string",
 *          example="Петров Петр Петрович"
 *     ),
 *     @OA\Property(
 *          description="e-mail",
 *          property="email",
 *          type="string",
 *          example="test2@tst.ts"
 *     ),
 *     @OA\Property(
 *          description="Дата/время подтверждения e-mail",
 *          property="email_verified_at",
 *          type="DateTime",
 *          example=""
 *     ),
 *     @OA\Property(
 *          description="Дата/время создания",
 *          property="created_at",
 *          type="DateTime",
 *          example="2022-10-28T07:34:34.000000Z"
 *     ),
 *     @OA\Property(
 *          description="Дата/время изменения",
 *          property="updated_at",
 *          type="DateTime",
 *          example="2023-01-17T11:47:46.000000Z"
 *     ),
 *     @OA\Property(
 *          description="Номер в астериске",
 *          property="number",
 *          type="string",
 *          example="1002"
 *     ),
 *     @OA\Property(
 *          description="Заблокирован (0 - нет, 1 - да)",
 *          property="blocked",
 *          type="integer",
 *          example="0"
 *     ),
 *     @OA\Property(
 *          description="Должность",
 *          property="position",
 *          type="string",
 *          example="рядовой"
 *     ),
 *     @OA\Property(
 *          description="Отдел",
 *          property="department",
 *          type="string",
 *          example="просвещение"
 *     ),
 *     @OA\Property(
 *          description="СНИЛС",
 *          property="snils",
 *          type="string",
 *          example="123457"
 *     ),
 *     @OA\Property(
 *          description="Имя",
 *          property="first_name",
 *          type="string",
 *          example="Петр"
 *     ),
 *     @OA\Property(
 *          description="Отчество",
 *          property="second_name",
 *          type="string",
 *          example="Петрович"
 *     ),
 *     @OA\Property(
 *          description="Фамилия",
 *          property="last_name",
 *          type="string",
 *          example="Петров"
 *     ),
 *     @OA\Property(
 *          description="ID пользователя в Matrix",
 *          property="matrix_user",
 *          type="string",
 *          example="@u3:matrix.shvetsov.tech"
 *     ),
 *     @OA\Property(
 *          description="token пользователя в Matrix",
 *          property="matrix_token",
 *          type="string",
 *          example="syt_dTM_ERXuOQmBuFrIrpqZVNon_2yOqIV"
 *     ),
 *     @OA\Property(
 *          description="Дата/время пометки на удаление",
 *          property="deleted_at",
 *          type="DateTime",
 *          example=""
 *     ),
 *     @OA\Property(
 *          description="device пользователя в Matrix",
 *          property="matrix_device",
 *          type="string",
 *          example="PWKEPFRUGV"
 *     ),
 *     @OA\Property(
 *          description="assword пользователя в Matrix",
 *          property="matrix_password",
 *          type="string",
 *          example=""
 *     ),
 *     @OA\Property(
 *          description="Аватар (относительная ссылка)",
 *          property="file",
 *          type="string",
 *          example=""
 *     ),
 *     @OA\Property(
 *          description="Настройки для мобильного приложения",
 *          property="mobile_settings",
 *          type="object",
 *          example=""
 *     ),
 *     @OA\Property(
 *          description="Аватар (ссылка)",
 *          property="file_full",
 *          type="string",
 *          example=""
 *     ),
 * )
 */
class User extends Authenticatable implements JWTSubject
{
    use HasApiTokens, HasFactory, Notifiable, HasRoles, SoftDeletes;

    /**
     * The attributes that are mass assignable.
     *
     * @var array<int, string>
     */
    protected $fillable = [
        'name',
        'email',
        'password',
        'number',
        'blocked',
        'position',
        'department',
        'snils',
        'first_name',
        'second_name',
        'last_name',
        'matrix_user',
        'matrix_token',
        'matrix_device',
        'matrix_password',
        'file',
        'mobile_settings',
        'device_token',
    ];

    /**
     * The attributes that should be hidden for serialization.
     *
     * @var array<int, string>
     */
    protected $hidden = [
        'password',
        'remember_token',
        //'matrix_password',
    ];

    protected $appends = [
        'file_full'
    ];

    public function getFileFullAttribute()
    {
        return $this->file ? env('APP_URL') . $this->file : $this->file;
    }

    /**
     * The attributes that should be cast.
     *
     * @var array<string, string>
     */
    protected $casts = [
        'email_verified_at' => 'datetime',
        'created_at' => 'datetime',
        'updated_at' => 'datetime',
        'deleted_at' => 'datetime',
        'mobile_settings' => 'object'
        //'matrix' => 'object',
    ];

    public static function boot()
    {
        parent::boot();

        self::created(static function (self $user) {
            AsteriskService::saveUserNumber($user);
        });

        self::updated(static function (self $user) {
            AsteriskService::saveUserNumber($user);
        });
    }

    /**
     * @param \Illuminate\Database\Eloquent\Builder $query
     * @return \Illuminate\Database\Eloquent\Builder
     */
    public function scopeNotBlocked($query)
    {
        return $query->where('blocked', 0);
    }

    public function getJWTIdentifier()
    {
        return $this->getKey();
    }

    public function getJWTCustomClaims()
    {
        return [];
    }

    public function tasks(): HasMany
    {
        return $this->hasMany(Task::class);
    }

    public function sprints(): HasMany
    {
        return $this->hasMany(Sprint::class);
    }

    public function events(): HasMany
    {
        return $this->hasMany(Event::class);
    }

    public function eventMembers(): BelongsToMany
    {
        return $this->belongsToMany(Event::class, "tasks_events_users_relations");
    }

    public function calls(): HasMany
    {
        return $this->hasMany(Call::class);
    }

    /**
     * @return \Illuminate\Database\Eloquent\Relations\HasOne
     */
    public function sip()
    {
        return $this->hasOne(CallSipUser::class);
    }

    public function getNameSurname(): string
    {
        if ($this->first_name && $this->second_name) {
            return $this->first_name . ' ' . $this->second_name;
        }

        return $this->name;
    }

    public function getSipNumber(): string
    {
        if ($this->sip) {
//            return $this->sip->number;
            return sprintf('sip:%s@%s', $this->sip->number, getenv('ASTERISK_WS_HOST'));  // to config OR db
        }
        return '';
    }

    public function contacts(): HasMany
    {
        return $this->hasMany(Contact::class);
    }
}
