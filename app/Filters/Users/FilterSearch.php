<?php

namespace App\Filters\Users;

use Illuminate\Database\Eloquent\Builder;
use Spatie\QueryBuilder\Filters\Filter;

class FilterSearch implements Filter
{

    public function __invoke(Builder $query, $value, string $property)
    {
        $query->where('email', $value)
            ->orWhere('name', 'ilike', '%' . $value . '%')
            ->orWhere('position', 'ilike', '%' . $value . '%')
            ->orWhere('department', 'ilike', '%' . $value . '%')
            ->orWhere('snils', 'ilike', '%' . $value . '%')
            ->orWhere('number', 'ilike', '%' . $value . '%');
    }
}
