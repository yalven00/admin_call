<?php

namespace App\Http\Requests\Task\Template;

use App\Http\Requests\ApiRequest;
use App\Models\Tasks\Task;
use App\Models\User;
use Illuminate\Foundation\Http\FormRequest;
use Illuminate\Validation\Rule;

class StoreRequest extends ApiRequest
{
    /**
     * Determine if the user is authorized to make this request.
     *
     * @return bool
     */
//    public function authorize()
//    {
//        return false;
//    }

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
                Rule::exists(Task::class, 'id')
            ],
            'user_id' => [
                'integer',
                Rule::exists(User::class, 'id')
            ],
            'template' => [
                'json',
            ],
        ];
    }
}
