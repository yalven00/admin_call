<?php

namespace App\Http\Requests\Task\CheckList;

use App\Http\Requests\ApiRequest;
use App\Models\Tasks\Task;
use App\Models\User;
use Illuminate\Foundation\Http\FormRequest;
use Illuminate\Validation\Rule;

class StoreRequest extends UpdateRequest
{

    public function rules()
    {
        $rules = parent::rules();
        $rules['task_id'][] = 'required';
        $rules['name'][] = 'required';
        return $rules;
    }

}
