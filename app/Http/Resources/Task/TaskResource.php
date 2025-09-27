<?php

namespace App\Http\Resources\Task;

use App\Http\Requests\Task\IndexRequest;
use App\Http\Resources\Comment\CommentResource;
use App\Http\Resources\File\FileResource;
use App\Http\Resources\Task\Event\EventResource;
use App\Http\Resources\Task\Sprint\SprintShortlyResource;
use App\Http\Resources\User\UserShortlyResource;
use App\Models\Tasks\Performer;
use App\Models\Tasks\Task;
use Illuminate\Http\Resources\Json\JsonResource;

/**
 * @mixin Task
 */
class TaskResource extends JsonResource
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
        $isKanbanView = !empty($request['view']) && $request['view'] === IndexRequest::VIEW_TYPE_KANBAN;
        $isListView = !empty($request['view']) && $request['view'] === IndexRequest::VIEW_TYPE_LIST;
        $isView = !$isKanbanView && !$isListView;

        $subTasks = $isKanbanView ? [] : $this->children;
        $countSubTasks = $isKanbanView ? 0 : count($subTasks); //$this->descendants()->count()

        $template = TaskTemplateResource::make($this->template)->toArray($request);

        $taskInfo = TaskShortlyResource::make($this)->toArray($request);

        return $taskInfo + [
                'parent_task' => $isView ? new self($this->whenLoaded('parent')) : [],
                'sub_tasks' => $subTasks ? self::collection($subTasks) : [],
                'count_sub_tasks' => $countSubTasks,
                'files' => $isView ? FileResource::collection($this->fileAttachment) : [],
                'sprints' => $isView ? SprintShortlyResource::collection($this->sprints) : [],
                'checklist' => $isView ? CheckListResource::collection($this->checklist) : [],
                'comments' => $isView ? CommentResource::collection($this->commentAttachment) : [],
                'events' => $isView ? EventResource::collection($this->events) : [],
                'count_files' => $this->fileAttachment()->count(),
                'tags' => TaskTagResource::collection($this->tags),
                'members' => $isView ? $this->getMembers($request) : [],
//            'histories' => $isView ? TaskHistoryResource::collection($this->histories) : [],
                'template' => $template,
                'user' => $isView ? UserShortlyResource::make($this->user)->toArray($request) : [],
            ];
    }

    private function getMembers($request): array
    {
        $performers = [
            Performer::ROLE_EXECUTOR => 'executors',
            //Performer::ROLE_AUTHOR => 'authors',
            Performer::ROLE_RESPONSIBLE => 'responsible',
            Performer::ROLE_OBSERVER => 'observers'
        ];

        $result = ['executors' => [], 'responsible' => [], 'observers' => [], /*'authors' => []*/];

        foreach ($this->performers as $performer) {
            $data = TaskPerformerResource::make($performer)->toArray($request);
            $result[$performers[$performer->role] ?? '-'][] = $data;
        }

        return $result;
    }

}
