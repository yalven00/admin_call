<?php

namespace App\Http\Requests\Task;

use App\Http\Requests\ApiRequest;
use App\Models\File\Attachment;
use App\Models\Tasks\Events\Event;
use App\Models\Tasks\Sprints\Sprint;
use App\Models\Tasks\Tags\Tag;
use App\Models\Tasks\Task;
use App\Models\Tasks\Template;
use App\Models\User;
use Illuminate\Validation\Rule;
use Illuminate\Contracts\Validation\Validator;
use Illuminate\Http\Exceptions\HttpResponseException;

/**
 * Class StoreRequest
 * @package App\Http\Requests\Task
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
        $rules['description'][] = 'required';
        $rules['chat_comment_id'] = ['integer'];
        $rules['template_id'] = ['integer'];
        return $rules;
    }
}
