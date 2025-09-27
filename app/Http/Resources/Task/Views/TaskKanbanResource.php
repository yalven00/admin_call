<?php

namespace App\Http\Resources\Task\Views;

use App\Http\Resources\Task\TaskResource;
use App\Models\Tasks\Task;
use Illuminate\Http\Resources\Json\ResourceCollection;

/**
 */
class TaskKanbanResource extends ResourceCollection
{

    /**
     * Transform the resource collection into an array.
     *
     * @param \Illuminate\Http\Request $request
     * @return array
     */
    public function toArray($request)
    {
        $statuses = [Task::STATUS_NEW => 'new', Task::STATUS_IN_WORK => 'in_work', Task::STATUS_DONE => 'done'];
        $result = ['new' => [], 'in_work' => [], 'done' => []];

        foreach ($this->collection->all() as $task) {
            $result[$statuses[$task->status] ?? '-'][] = TaskResource::make($task);
        }

        return $result;
    }

}
