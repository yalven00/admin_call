<?php

namespace App\Models\Comment;

use App\Models\File\FileAttachable;
use App\Models\BaseModel;
use App\Models\User;
use Carbon\Carbon;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\SoftDeletes;
use Kalnoy\Nestedset\NodeTrait;

/**
 * @property integer $id
 * @property integer $user_id
 * @property integer $_lft
 * @property integer $_rgt
 * @property integer $parent_id
 * @property string $text_comment
 * @property Carbon $created_at
 * @property ?Carbon $updated_at
 * @property ?Carbon $deleted_at
 *
 * @property User $user
 */

/**
 * @OA\Schema(
 *     schema="Comment",
 *     title="Комментарий",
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
 *          description="ID родительского комментария",
 *          property="parent_id",
 *          type="integer",
 *          example=""
 *     ),
 *     @OA\Property(
 *          description="Текст",
 *          property="text_comment",
 *          type="string",
 *          example="Уволю за то, что не полил цветы"
 *     ),
 * )
 */
class Comment extends BaseModel
{
    use NodeTrait, HasFactory, FileAttachable, SoftDeletes;

    protected $table = 'comments';

    /**
     * The attributes that are mass assignable.
     *
     * @var array<int, string>
     */
    protected $fillable = [
        'user_id',
        'text_comment',
        '_lft',
        '_rgt',
        'parent_id',
    ];

    /**
     * The attributes that should be cast to native types.
     *
     * @var array
     */
    protected $casts = [
        'created_at' => 'datetime',
        'updated_at' => 'datetime',
        'deleted_at' => 'datetime',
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
     * @return string
     */
    public function getCreatedAt(): string
    {
        if ((\Illuminate\Support\Carbon::parse($this->created_at))->isToday()) {
            return $this->created_at->format('H:i');
        }
        return $this->created_at->format('H:i (d.m.Y)');
    }
}
