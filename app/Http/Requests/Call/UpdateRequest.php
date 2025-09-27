<?php

namespace App\Http\Requests\Call;

use App\Http\Requests\ApiRequest;
use App\Models\Calls\Call;
use Illuminate\Validation\Rule;

/**
 * Class UpdateRequest
 * @package App\Http\Requests\Call
 */
class UpdateRequest extends ApiRequest
{

    /**
     * Get the validation rules that apply to the request.
     *
     * @return array
     */
    public function rules()
    {
        //todo refactor store request merge
        return [
            'title' => [
                'string',
                'min:5',
                'max:255',
            ],
            'error' => [
                'string',
                'max:255',
            ],
            'description' => [
                'string'
            ],
            'status' => [
                'integer',
                Rule::in(Call::STATUSES)
            ],
            'type' => [
                'integer',
                Rule::in(Call::TYPES)
            ],
        ];
    }

    public function messages()
    {
        return [
            'title' => 'Некорректный заголовок',
        ];
    }
}
