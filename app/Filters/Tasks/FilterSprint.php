<?php

namespace App\Filters\Tasks;

use App\Models\Tasks\Sprints\Sprint;
use App\Models\Tasks\Sprints\SprintRelation;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Support\Facades\DB;
use Spatie\QueryBuilder\Filters\Filter;

class FilterSprint implements Filter
{
    public const NOT_SPRINT_PARAM_VALUE = 'null';

    public function __invoke(Builder $query, $value, string $property)
    {
        /**
         * Если приходит значение 'null', то ищем задачи не в активном спринте,
         * чтобы исключить задачи в активном спринте
         */
        if ($value === self::NOT_SPRINT_PARAM_VALUE) {
            $query->whereNotIn('id', function ($query) {
                $query->select('task_id')
                    ->from('tasks_sprints AS sp')
                    ->join('tasks_sprints_relations', 'sprint_id', '=', 'sp.id')
                    ->where('status', Sprint::STATUS_IN_WORK);
            });
//            $query->whereNotExists(function (\Illuminate\Database\Query\Builder $query) {
//                $query->select(DB::raw(1))
//                    ->from('tasks_sprints AS sp')
//                    ->join('tasks_sprints_relations', 'sprint_id', '=', 'sp.id')
//                    ->where('status', Sprint::STATUS_IN_WORK);
//            });
            return;
        }

        $query->whereIn('id', function ($query) use ($value) {
            $query->select('task_id')
                ->from(SprintRelation::tableName())
                ->where('sprint_id', (int)$value);
        });
    }
}
