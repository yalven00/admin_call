<?php

namespace App\Http\Requests\Task\CheckList;

use App\Http\Requests\ApiRequest;
use App\Models\Tasks\Task;
use Illuminate\Validation\Rule;

/**
 * Class IndexRequest
 * @package App\Http\Requests\Task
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
            'task_id' => ['required', 'integer'],
        ];
    }
}
