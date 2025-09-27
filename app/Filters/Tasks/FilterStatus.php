<?php

namespace App\Filters\Tasks;

use Illuminate\Database\Eloquent\Builder;
use Spatie\QueryBuilder\Filters\Filter;

class FilterStatus implements Filter
{
    public function __invoke(Builder $query, $value, string $property)
    {

    }
}
