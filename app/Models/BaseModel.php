<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\SoftDeletes;

/**
 * Class Base
 * @package App\Models
 * @method static |non-static $this find($id, $columns = ['*'])
 * @method static |non-static $this where($column, $operator = null, $value = null, $boolean = 'and')
 * @method static |non-static $this orderBy($column, $direction = 'asc')
 * @method static |non-static paginate($perPage = 15, $columns = ['*'], $pageName = 'page', $page = null)
 */
abstract class BaseModel extends Model
{

    /**
     * @return string
     */
    public static function tableName(): string
    {
        return with(new static)->getTable();
    }

    /**
     * @param \Illuminate\Database\Eloquent\Builder $query
     * @param int $userId
     * @return \Illuminate\Database\Eloquent\Builder
     */
    public function scopeAuthor($query, int $userId = null)
    {
        return $query->where('user_id', $userId ?: Auth()->id());
    }

    /**
     * @param int $userId
     * @return bool
     */
    public function isAuthor(int $userId): bool
    {
        return isset($this->user_id) && $this->user_id === $userId;
    }
}
