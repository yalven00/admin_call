<?php

namespace App\Http\Requests\Task\Sprint;

use App\Http\Requests\ApiRequest;
use Illuminate\Validation\Rule;

/**
 * Class IndexRequest
 * @package App\Http\Requests\Sprint
 */
class IndexRequest extends ApiRequest
{
    public const VIEW_TYPE_LIST = 'list';
    public const VIEW_TYPE_TASKS_LIST = 'with-tasks';

    public const VIEW_TYPES = [
        self::VIEW_TYPE_TASKS_LIST,
        self::VIEW_TYPE_LIST,
    ];

    /**
     * Get the validation rules that apply to the request.
     *
     * @return array
     */
    public function rules(): array
    {
        return [
            'view' => [
                'nullable',
                'sometimes',
                Rule::in(self::VIEW_TYPES)
            ],
        ];
    }
}
