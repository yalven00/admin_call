<?php

namespace App\Http\Requests\Task\Event;

use App\Http\Requests\ApiRequest;

/**
 * Class StoreRequest
 * @package App\Http\Requests\Task\Event
 *
 *  * @OA\Schema(
 *     schema="EventStoreRequest",
 *     title="Мероприятие - Request",
 *     allOf={
 *         @OA\Schema(ref="#/components/schemas/EventIncomingData")
 *     },
 *     @OA\Property(
 *          title="Участники",
 *          description="массив id",
 *          property="users",
 *          type="array",
 *          example={1, 2, 3},
 *          @OA\Items(type="integer")
 *     ),
 *     @OA\Property(
 *          description="Id - спринта",
 *          property="sprint_id",
 *          type="integer",
 *          example="1"
 *     ),
 *     @OA\Property(
 *          description="Id - задачи",
 *          property="task_id",
 *          type="integer",
 *          example="1"
 *     ),
 *     @OA\Property(
 *          title="Прикрепленные файлы",
 *          description="массив id",
 *          property="file_ids",
 *          type="array",
 *          example={1, 2, 3},
 *          @OA\Items(type="integer")
 *     ),
 * )
 */
class StoreRequest extends ApiRequest
{

    /**
     * Get the validation rules that apply to the request.
     *
     * @return array
     */
    public function rules(UpdateRequest $updateRequest): array
    {
        $rules = $updateRequest->rules();
        $rules['title'][] = 'required';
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
