<?php

namespace App\Filters\Tasks;

use App\Models\Tasks\Performer;
use Illuminate\Database\Eloquent\Builder;
use Spatie\QueryBuilder\Filters\Filter;

class FilterRole implements Filter
{
    public function __invoke(Builder $query, $value, string $property)
    {
        if (empty($value)) {
            return;
        }

        $roles = array_map('intval', (array)$value);

        if (in_array(0, $roles, true)) { //all roles
            return;
        }

        if (in_array(Performer::ROLE_AUTHOR, $roles, true)) {
            $query->where('user_id', auth()->user()->id);
            return;
        }

        $query->whereHas('performers', function (Builder $query) use ($value) {
            return $query->where('role', $value)
                ->where('user_id', auth()->user()->id);
        });
    }

}
