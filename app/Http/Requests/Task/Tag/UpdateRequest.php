<?php

namespace App\Http\Requests\Task\Tag;

use App\Http\Requests\ApiRequest;
use App\Models\Tasks\Tags\Tag;
use Illuminate\Validation\Rule;

class UpdateRequest extends ApiRequest
{
    /**
     * Get the validation rules that apply to the request.
     *
     * @return array
     */
    public function rules(): array
    {
        return [
            'title' => [
                'string',
                'min:2',
                'max:255',
                'unique:tasks_tags',    //TODO: extend to fix same-task title check
            ],
            'description' => [
                'string',
                'nullable',
            ],
            'status' => [
                'integer',
                Rule::in(Tag::STATUSES),
            ],
        ];
    }

    public function messages(): array
    {
        return [
            'title' => 'Некорректный заголовок',
        ];
    }

    public function all($keys = null)
    {
        $attributes = parent::all();
        if (isset($attributes['title'])) {
            $attributes['title'] = ucfirst(strtolower(trim($attributes['title'])));
        }
        return $attributes;
    }
}
