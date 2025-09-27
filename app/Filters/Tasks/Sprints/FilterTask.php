<?php

namespace App\Filters\Tasks\Sprints;

use App\Models\Tasks\Sprints\SprintRelation;
use Illuminate\Database\Eloquent\Builder;
use Spatie\QueryBuilder\Filters\Filter;

class FilterTask implements Filter
{
    public function __invoke(Builder $query, $value, string $property)
    {
        $query->whereIn('id', function ($query) use ($value) {
            $query->select('sprint_id')
                ->from(SprintRelation::tableName())
                ->where('task_id', (int)$value);
        });
    }
}
