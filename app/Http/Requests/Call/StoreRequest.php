<?php

namespace App\Http\Requests\Call;

use App\Http\Requests\ApiRequest;
use App\Models\Calls\Call;
use Illuminate\Validation\Rule;

/**
 * Class StoreRequest
 * @package App\Http\Requests\Call
 */
class StoreRequest extends ApiRequest
{

    /**
     * Get the validation rules that apply to the request.
     *
     * @return array
     */
    public function rules()
    {
        return [
            'title' => [
                'string',
                'min:2',
                'max:255',
            ],
            'description' => [
                'string',
                'nullable',
            ],
            'status' => [
                'required',
                'integer',
                Rule::in(Call::STATUSES)
            ],
            'type' => [
                'required',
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
