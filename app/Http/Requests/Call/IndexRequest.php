<?php

namespace App\Http\Requests\Call;

use App\Http\Requests\ApiRequest;
use App\Models\Calls\Call;
use Illuminate\Validation\Rule;

/**
 * Class IndexRequest
 * @package App\Http\Requests\Call
 */
class IndexRequest extends ApiRequest
{
    public const SORT_TYPE_STATUS = 'status';

    public const SORT_TYPES = [
        self::SORT_TYPE_STATUS,
    ];

    /**
     * Get the validation rules that apply to the request.
     *
     * @return array
     */
    public function rules()
    {
        return [
            'type' => [
                'sometimes',
                Rule::in(Call::TYPES)
            ],
            'sort' => [
                'sometimes',
                Rule::in(self::SORT_TYPES)
            ],
            'status' => ['sometimes', 'nullable', 'array'],
            'status.*' => [
                'sometimes',
                Rule::in(Call::STATUSES)
            ],
        ];
    }
}
