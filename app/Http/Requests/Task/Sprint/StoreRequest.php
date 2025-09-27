<?php

namespace App\Http\Requests\Task\Sprint;

use App\Http\Requests\ApiRequest;
use App\Models\Tasks\Events\Event;
use App\Models\Tasks\Sprints\Sprint;
use App\Models\Tasks\Task;
use App\Models\User;
use App\Services\Tasks\PerformerService;
use Illuminate\Validation\Rule;

/**
 * Class StoreRequest
 * @package App\Http\Requests\Task\Sprint
 *
 * @OA\Schema(
 *     schema="SprintStoreRequest",
 *     title="Спринт - Create Request",
 *     required={"title"},
 *     allOf={
 *         @OA\Schema(ref="#/components/schemas/SprintUpdateRequest"),
 *     },
 *     @OA\Property(
 *          description="Id главной задачи",
 *          property="super_task_id",
 *          type="integer",
 *          example="1"
 *     )
 * )
 */
class StoreRequest extends ApiRequest
{
    /**
     * Get the validation rules that apply to the request.
     *
     * @return array
     */
    public function rules(UpdateRequest $updateRequest, PerformerService $performerService): array
    {
        $rules = $updateRequest->rules($performerService);
        $rules['title'][] = 'required';
        $rules['super_task_id'] = ['integer', 'nullable'];

        return $rules;
    }

    public function messages(): array
    {
        return [
            'title' => 'Некорректный заголовок',
        ];
    }
}
