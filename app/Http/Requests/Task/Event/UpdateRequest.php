<?php

namespace App\Http\Requests\Task\Event;

use App\Http\Requests\ApiRequest;
use App\Models\File\Attachment;
use App\Models\Tasks\Events\Event;
use Illuminate\Validation\Rule;

/**
 * Class UpdateRequest
 * @package App\Http\Requests\Task\Event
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
                'type' => [
                    'integer',
                    'required',
                    Rule::in(array_keys(Event::TYPES))
                ],
                'location' => [
                    'string',
                    'nullable',
                ],
                'start_at' => [
                    'date',
                    'required',
                ],
                'time_start' => [
                    'date_format:H:i',
                    'required',
                ],
                'time_end' => [
                    'date_format:H:i',
                    'after:time_start',
                    'required',
                ],
                'is_all_day' => [
                    'integer',
                    Rule::in([
                        Event:: IS_ALL_DAY_TRUE,
                        Event:: IS_ALL_DAY_FALSE,
                    ])
                ],
                'is_invite_others' => [
                    'integer',
                    Rule::in([
                        Event:: IS_INVITE_OTHER_TRUE,
                        Event:: IS_INVITE_OTHER_FALSE,
                    ])
                ],
                'notification_type' => [
                    'integer',
                    Rule::in(Event::NOTIFICATION_TYPES)
                ],
                'reply_type' => [
                    'integer',
                    Rule::in(Event::REPLY_TYPES)
                ],
                'task_id' => [
                    'integer',
                    'nullable',
                    'prohibited_unless:sprint_id,null',
                ],
                'sprint_id' => [
                    'integer',
                    'nullable',
                    'prohibited_unless:task_id,null',
                ],
                'file_ids' => [
                    'sometimes',
                    'nullable',
                    'array',
                ],
                'file_ids.*' => [
                    'sometimes',
                    'integer',
                    Rule::exists(Attachment::class, 'id'),
                ],
            ] + $this->getDaysWeekValidationRules();
    }

    /**
     * @return array
     */
    public static function getDaysWeekValidationRules(): array
    {
        $rules = [];
        $days = ['is_mon', 'is_tue', 'is_wed', 'is_thur', 'is_fri', 'is_sat', 'is_sun'];
        foreach ($days as $day) {
            $rules[$day] = [
                'integer',
                'min: 0',
                'max: 1',
            ];
        }

        return $rules;
    }

    /**
     * @return array
     */
    public function messages(): array
    {
        return [
            'title' => 'Некорректный заголовок',
        ];
    }
}
