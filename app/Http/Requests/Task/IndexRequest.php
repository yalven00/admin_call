<?php

namespace App\Http\Requests\Task;

use App\Http\Requests\ApiRequest;
use App\Models\Tasks\Task;
use Illuminate\Validation\Rule;

/**
 * Class IndexRequest
 * @package App\Http\Requests\Task
 */
class IndexRequest extends ApiRequest
{
    public const SORT_TYPE_STATUS = 'status';
    public const VIEW_TYPE_KANBAN = 'kanban';
    public const VIEW_TYPE_LIST = 'list';

    public const SORT_TYPES = [
        self::SORT_TYPE_STATUS,
    ];

    public const VIEW_TYPES = [
        self::VIEW_TYPE_KANBAN,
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
            'role' => ['sometimes', 'nullable'],
            'type' => [
                'sometimes',
                Rule::in(Task::TYPES)
            ],
            'sort' => [
                'sometimes',
                Rule::in(self::SORT_TYPES)
            ],
            'view' => [
                'sometimes',
                'nullable',
                Rule::in(self::VIEW_TYPES)
            ],
            'status' => ['sometimes', 'nullable', 'array'],
            'status.*' => [
                'sometimes',
                Rule::in(array_keys(Task::STATUSES))
            ],
            'priority' => ['sometimes', 'nullable', 'array'],
            'priority.*' => [
                'sometimes',
                Rule::in(array_keys(Task::PRIORITIES))
            ],
            'parent_id' => ['sometimes', 'nullable'],
        ];
    }

    public function isKanbanView(): bool
    {
        $data = $this->validationData();
        return !empty($data['view']) && $data['view'] === self::VIEW_TYPE_KANBAN;
    }
}
