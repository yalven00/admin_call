<?php

namespace App\Filters\Tasks;

use Illuminate\Database\Eloquent\Builder;
use Spatie\QueryBuilder\Filters\Filter;

class FilterTitle implements Filter
{
    public function __invoke(Builder $query, $value, string $property)
    {
        if (is_numeric($value)) {
            $query->where('id', '=', $value);
            return;
        }

        $expression = "%{$value}%";

        $query->where(function (Builder $query) use ($expression) {
            $query->where('title', 'ilike', $expression)
                ->orwhere('description', 'ilike', $expression);
        });
    }
}
