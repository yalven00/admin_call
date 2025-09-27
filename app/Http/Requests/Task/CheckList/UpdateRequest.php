<?php

namespace App\Http\Requests\Task\CheckList;

use App\Http\Requests\ApiRequest;
use App\Models\Tasks\Task;
use Illuminate\Foundation\Http\FormRequest;
use Illuminate\Validation\Rule;

class UpdateRequest extends ApiRequest
{

    /**
     * Get the validation rules that apply to the request.
     *
     * @return array
     */
    public function rules()
    {
        return [
            'task_id' => [
                'integer',
                Rule::exists(Task::class, 'id'),
            ],
            'is_checked' => [
                'boolean',
            ],
            'name' => [
                'string',
            ],
        ];
    }
}
