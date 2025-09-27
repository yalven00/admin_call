<?php

namespace App\Http\Requests\Task\Sprint;

use App\Http\Requests\ApiRequest;
use App\Models\Tasks\Events\Event;
use App\Models\Tasks\Sprints\Sprint;
use App\Models\Tasks\Task;
use App\Services\Tasks\PerformerService;
use Illuminate\Validation\Rule;

/**
 * Class UpdateRequest
 * @package App\Http\Requests\Task\Sprint
 *
 * @OA\Schema(
 *     schema="SprintUpdateRequest",
 *     title="Спринт - Update Request",
 *     allOf={
 *         @OA\Schema(ref="#/components/schemas/SprintIncomingData")
 *     },
 *     @OA\Property(
 *          title="Задачи",
 *          description="массив id",
 *          property="tasks",
 *          example={1, 2, 3},
 *          type="array",
 *          @OA\Items(type="integer")
 *     ),
 *     @OA\Property(
 *          title="События",
 *          description="массив id",
 *          property="events",
 *          example={1, 2, 3},
 *          type="array",
 *          @OA\Items(type="integer")
 *     ),
 *     @OA\Property(
 *          title="Состав команды",
 *          property="perfomers",
 *          type="array",
 *          example={
 *              "executors": {1, 2, 3},
 *              "responsible": {1, 2, 3},
 *              "observers": {1, 2, 3},
 *          },
 *          @OA\Items(@OA\Schema(type="array"))
 *     ),
 * )
 */
class UpdateRequest extends ApiRequest
{

    /**
     * Get the validation rules that apply to the request.
     * @param PerformerService $performerService
     * @return array
     */
    public function rules(PerformerService $performerService): array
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
                    'integer',
                    'nullable',
                    Rule::in(array_keys(Sprint::STATUSES))
                ],
                'duration' => [
                    'integer',
                    'nullable',
                    Rule::in(array_keys(Sprint::DURATIONS))
                ],
                'start_at' => [
                    'nullable',
                    'date'
                ],
                'expired_at' => [
                    'nullable',
                    'date'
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
                'tasks' => [
                    'sometimes',
                    'nullable',
                    'array',
                ],
                'tasks.*' => [
                    'sometimes',
                    'integer',
                    Rule::exists(Task::class, 'id'),
                ],
            ] + $performerService->getMembersRules();
    }

    public function messages(): array
    {
        return [
            'title' => 'Некорректный заголовок',
        ];
    }
}
