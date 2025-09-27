<?php

namespace App\Http\Requests\Task\Tag;

use App\Http\Requests\ApiRequest;
use App\Models\Tasks\Tags\Tag;
use Illuminate\Validation\Rule;

/**
 * Class StoreRequest
 * @package App\Http\Requests\Task\Tag
 */
class StoreRequest extends UpdateRequest
{

    /**
     * Get the validation rules that apply to the request.
     *
     * @return array
     */
    public function rules(): array
    {
        $rules = parent::rules();
        $rules['title'][] = 'required';
        return $rules;
    }
}
