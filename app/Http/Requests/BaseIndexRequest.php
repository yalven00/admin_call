<?php

namespace App\Http\Requests;


use App\Http\Requests\ApiRequest;
use App\Models\Tasks\Task;
use Illuminate\Validation\Rule;

class BaseIndexRequest extends ApiRequest
{
    /**
     * Get the validation rules that apply to the request.
     *
     * @return array
     */
    public function rules(): array
    {
        return [
        ];
    }
}
