<?php

namespace App\Http\Requests\Task\Event;

use App\Http\Requests\ApiRequest;
use Illuminate\Validation\Rule;

/**
 * Class IndexRequest
 * @package App\Http\Requests\Event
 */
class IndexRequest extends ApiRequest
{
    /**
     * Get the validation rules that apply to the request.
     *
     * @return array
     */
    public function rules(): array
    {
        return [
            'limit' => [
                'integer',
                'nullable',
            ],
        ];
    }
}
