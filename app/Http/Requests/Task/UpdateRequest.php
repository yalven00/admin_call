<?php

namespace App\Http\Requests\Task;

use App\Http\Requests\ApiRequest;
use App\Models\File\Attachment;
use App\Models\Tasks\Events\Event;
use App\Models\Tasks\Sprints\Sprint;
use App\Models\Tasks\Tags\Tag;
use App\Models\Tasks\Task;
use App\Models\User;
use Illuminate\Validation\Rule;

/**
 * Class UpdateRequest
 * @package App\Http\Requests\Task
 */
class UpdateRequest extends ApiRequest
{

    /**
     * Get the validation rules that apply to the request.
     *
     * @return array
     */
    public function rules(): array
    {
        //todo refactor store request merge
        return [
                'title' => [
                    'string',
                    'min:5',
                    'max:255',
                ],
                'description' => [
                    'string',
                ],
                'type' => ['integer'],
                'start_at' => [
                    'nullable',
                    'date',
                ],
                'expired_at' => [
                    'nullable',
                    'date',
                ],
                'status' => [
                    'integer',
                    Rule::in(array_keys(Task::STATUSES)),
                ],
                'duration' => [
                    'sometimes',
                    'integer',
                    'min:0',
                    'max:744',
                ],
                'story_points' => [
                    'sometimes',
                    'nullable',
                    'integer',
                ],
                'priority' => [
                    'sometimes',
                    'integer',
                    Rule::in(array_keys(Task::PRIORITIES)),
                ],
                'parent_id' => [
                    'sometimes',
                    'nullable',
                    'integer',
                    Rule::exists(Task::class, 'id'),
                ],
                'sub_tasks' => [
                    'sometimes',
                    'array',
                ],
                'sub_tasks.*' => [
                    'sometimes',
                    'integer',
                    Rule::exists(Task::class, 'id'),
                ],
                'tags' => [
                    'sometimes',
                    'nullable',
                    'array',
                ],
                'tags.*' => [
                    'sometimes',
                    'integer',
                    Rule::exists(Tag::class, 'id'),
                ],
                'events' => [
                    'sometimes',
                    'nullable',
                    'array',
                ],
                'events.*' => [
                    'sometimes',
                    'integer',
                    Rule::exists(Event::class, 'id'),
                ],
                'files_ids' => [
                    'sometimes',
                    'array',
                ],
                'files_ids.*' => [
                    'sometimes',
                    'integer',
                    Rule::exists(Attachment::class, 'id'),
                ],
                'sprint_id' => [
                    'sometimes',
                    'integer',
                    Rule::exists(Sprint::class, 'id'),
                ],
                'is_attach_sprint' => [
                    'boolean',
                ],
            ] + $this->getMembersRules();
    }


    /**
     * @return array
     */
    protected function getMembersRules(): array
    {
        $members = [];
        $members['members'] = ['array'];
        foreach (['executors', 'responsible', 'observers', /*'authors'*/] as $keyName) {
            $members['members.' . $keyName] = ['array'];
            $members['members.' . $keyName . '.*'] = [
                'required',
                'integer',
                Rule::exists(User::class, 'id'),
            ];
        }

        return $members;
    }

    public function messages(): array
    {
        return self::getMessages();
    }

    public static function getMessages(): array
    {
        return [
            'title.string' => 'Не корректный заголовок',
            'title.min' => 'Не корректный заголовок',

            'description.required' => 'Не корректное описание задачи',
            'description.string' => 'Не корректное описание задачи',
        ];
    }
}
