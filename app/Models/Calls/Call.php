<?php

namespace App\Models\Calls;

use App\Models\BaseModel;
use App\Models\User;
use Carbon\Carbon;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\SoftDeletes;

/**
 * @property integer $id
 * @property integer $user_id
 * @property integer $type
 * @property integer $status
 * @property integer $ring_time
 * @property string $title
 * @property string $error
 * @property string $description
 * @property Carbon $created_at
 * @property Carbon $end_call_at
 * @property ?Carbon $updated_at
 * @property ?Carbon $deleted_at
 *
 * @property User $user
 */

class Call extends BaseModel
{
    use HasFactory, SoftDeletes;

    public const TYPE_IN = 1;
    public const TYPE_OUT = 2;

    public const TYPES = [
        self::TYPE_IN,
        self::TYPE_OUT,
    ];

    public const STATUS_CONNECTING = 1;
    public const STATUS_CONFIRMED = 2;
    public const STATUS_RING = 3;
    public const STATUS_ERROR = 4;
    public const STATUS_ENDED = 5;

    public const STATUSES = [
        self::STATUS_CONNECTING,
        self::STATUS_CONFIRMED,
        self::STATUS_RING,
        self::STATUS_ERROR,
        self::STATUS_ENDED,
    ];

    /**
     * The attributes that are mass assignable.
     *
     * @var array<int, string>
     */
    protected $fillable = [
        'user_id',
        'type',
        'status',
        'ring_time',
        'title',
        'description',
        'created_at',
        'deleted_at',
        'end_call_at',
        'error',
    ];

    /**
     * The attributes that should be hidden for serialization.
     *
     * @var array<int, string>
     */
    protected $hidden = [
        'id',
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
        'deleted_at' => 'datetime',
        'end_call_at' => 'datetime',
    ];

    /**
     * @return \Illuminate\Database\Eloquent\Relations\BelongsTo
     */
    public function user()
    {
        return $this->belongsTo(User::class);
    }

}
