<?php

namespace App\Filters\Users;

use Illuminate\Database\Eloquent\Builder;
use Spatie\QueryBuilder\Filters\Filter;

class FilterSipNumber implements Filter
{

    public function __invoke(Builder $query, $value, string $property)
    {
        $query->whereHas('sip', function (Builder $query) use ($value) {
            return $query->where('number', $value);
        });
    }
}
