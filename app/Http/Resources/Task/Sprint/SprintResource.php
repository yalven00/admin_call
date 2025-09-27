<?php

namespace App\Http\Resources\Task\Sprint;

use App\Http\Resources\Task\Event\EventResource;
use App\Http\Resources\Task\TaskShortlyResource;
use App\Models\Tasks\Sprints\Sprint;
use Illuminate\Http\Resources\Json\JsonResource;

/**
 * @mixin Sprint
 */
class SprintResource extends JsonResource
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
        $data = SprintShortlyResource::make($this)->toArray($request);

        return $data + [
            'superTask' =>  TaskShortlyResource::make($this->superTask),
            'tasks' => TaskShortlyResource::collection($this->tasks),
            'events' => EventResource::collection($this->events),
        ];
    }
}
