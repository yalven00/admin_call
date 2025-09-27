<?php

namespace App\Http\Resources\Task\Sprint;

use App\Http\Requests\Task\Sprint\IndexRequest;
use App\Http\Resources\Task\TaskShortlyResource;
use App\Http\Resources\User\UserShortlyResource;
use App\Models\Tasks\Sprints\Sprint;
use Illuminate\Http\Resources\Json\JsonResource;

/**
 * @mixin Sprint
 *
 * @OA\Schema(
 *     schema="SprintShortlyResource",
 *     title="Спринт - короткая запись",
 *     allOf={
 *         @OA\Schema(ref="#/components/schemas/SprintIncomingData"),
 *         @OA\Schema(ref="#/components/schemas/SprintInternalData"),
 *         @OA\Schema(ref="#/components/schemas/SprintPerformers")
 *     },
 *     @OA\Property(
 *         property="user",
 *         ref="#/components/schemas/SprintRelatedData/properties/user"
 *     ),
 *     @OA\Property(
 *         property="tasks",
 *         ref="#/components/schemas/SprintRelatedData/properties/tasks"
 *     ),
 *     @OA\Property(
 *         property="super_task",
 *         ref="#/components/schemas/SprintRelatedData/properties/super_task"
 *     )
 * )
 *
 */
class SprintShortlyResource extends JsonResource
{

    public static $wrap = null;

    /**
     * Transform the resource into an array.
     *
     * @param \Illuminate\Http\Request $request
     * @return array|\Illuminate\Contracts\Support\Arrayable|\JsonSerializable
     */
    public function toArray($request)
    {
        return [
            'id' => $this->id,
            'title' => $this->title,
            'description' => $this->description,
            'status' => $this->status,
            'status_name' => $this->getStatusName(),
            'duration' => $this->duration,
            'duration_name' => $this->getDurationName(),
            'start_at' => $this->start_at ? $this->start_at->format('Y-m-d') : '',
            'expired_at' => $this->expired_at ? $this->expired_at->format('Y-m-d') : '',
            'story_point_plan' => $this->story_point_plan,
            'story_point_fact' => $this->story_point_fact,
            'tasks_count' => $this->tasks_count,
            'tasks_done' => $this->tasks_done,
            'user' => UserShortlyResource::make($this->user),
            'performers' => $this->getMembers(),
            $this->mergeWhen($request->query("view") == IndexRequest::VIEW_TYPE_TASKS_LIST, [
                'superTask' =>  TaskShortlyResource::make($this->superTask),
                "tasks" =>  TaskShortlyResource::collection($this->tasks)
            ]),
        ];
    }

    //TODO: вынести в сервис
    protected function getMembers(): array
    {
        return [
            'executors' => UserShortlyResource::collection($this->executors()),
            'responsible' => UserShortlyResource::collection($this->responsible()),
            'observers' => UserShortlyResource::collection($this->observers()),
        ];
    }
}
