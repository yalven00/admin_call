<?php

namespace App\Services\Tasks;

use App\Filters\Tasks\FilterRole;
use App\Filters\Tasks\FilterSprint;
use App\Filters\Tasks\FilterTitle;
use App\Http\Resources\Task\TaskResource;
use App\Http\Resources\Task\Views\TaskKanbanResource;
use App\Models\Tasks\Events\Event;
use App\Models\Tasks\Performer;
use App\Models\Tasks\Sprints\Sprint;
use App\Models\Tasks\Tags\Tag;
use App\Models\Tasks\Task;
use Spatie\QueryBuilder\AllowedFilter;
use Spatie\QueryBuilder\QueryBuilder;
use App\Http\Requests\Task\IndexRequest;

class TaskService
{
    protected Task $task;
    protected Tag $tag;

    public function __construct(Task $task, Tag $tag)
    {
        $this->task = $task;
        $this->tag = $tag;
    }

    public function setRelations(Task $task, array $data)
    {
        $this->setTags($task, $data['tags'] ?? [])
            ->setParentTask($task, (int)($data['parent_id'] ?? 0))
            ->setSprint($task, (int)($data['sprint_id'] ?? 0), $data['is_attach_sprint'] ?? false)
            ->setSubTasks($task, $data['sub_tasks'] ?? [])
            ->setEvents($task, $data['events'] ?? [])
            ->setFiles($task, $data['files_ids'] ?? [])
            ->setMembers($task, $data['members'] ?? []);
    }

    /**
     * @param Task $task
     * @param array $tagsIds
     * @return $this
     */
    public function setTags(Task $task, array $tagsIds): self
    {
        if (empty($tagsIds)) {
            return $this;
        }

        $task->tags()->sync($tagsIds);

        return $this;
    }

    /**
     * @param Task $task
     * @param int $parentId
     * @return $this
     */
    public function setParentTask(Task $task, int $parentId): self
    {
        if (!$parentId) {
            return $this;
        }

        $parent = Task::findOrFail($parentId);
        $parent->appendNode($task);

        return $this;
    }

    /**
     * @param Task $task
     * @param int $sprintId
     * @param bool $isAttachSprint
     * @return $this
     */
    public function setSprint(Task $task, int $sprintId, bool $isAttachSprint): self
    {
        if (!$sprintId) {
            return $this;
        }

        /**
         * @var Sprint $sprint
         */
        $sprint = Sprint::findOrFail($sprintId);

        if ($isAttachSprint) {
            $sprint->tasks()->attach($task->id);
        } else {
            $sprint->tasks()->detach($task->id);
        }

        $sprint->reCount();

        return $this;
    }

    /**
     * @param Task $task
     * @param array $subTaskIds
     * @return $this
     */
    public function setSubTasks(Task $task, array $subTaskIds): self
    {
        if (empty($subTaskIds)) {
            return $this;
        }

        foreach ($subTaskIds as $taskId) {
            $subTask = Task::findOrFail($taskId);
            $subTask->appendToNode($task)->save();
        }

        return $this;
    }

    /**
     * @param Task $task
     * @param array $eventIds
     * @return $this
     */
    public function setEvents(Task $task, array $eventIds): self
    {
        if (empty($eventIds)) {
            return $this;
        }

        $task->events()->whereNotIn('id', $eventIds)->delete();
        foreach ($eventIds as $eventId) {
            $task->events()->save(Event::findOrFail($eventId));
        }

        return $this;
    }

    /**
     * @param Task $task
     * @param array $filesIds
     * @return $this
     */
    public function setFiles(Task $task, array $filesIds): self
    {
        if (empty($filesIds)) {
            return $this;
        }

        $attachments = $task->fileAttachment()->pluck('attachment_id')->toArray();

        foreach ($filesIds as $fileId) {
            if (!in_array($fileId, $attachments, true)) {
                $task->fileAttachment()->attach($fileId);
            }
        }

        return $this;
    }

    /**
     * @param Task $task
     * @param array $members
     * @return $this
     */
    public function setMembers(Task $task, array $members): self
    {
        if (empty($members)) {
            return $this;
        }

        Performer::where('task_id', $task->id)->delete();

        $keysName = [
            'executors' => Performer::ROLE_EXECUTOR,
            'responsible' => Performer::ROLE_RESPONSIBLE,
            'observers' => Performer::ROLE_OBSERVER,
            //'authors' => Performer::ROLE_AUTHOR
        ];

        $data = [];
        foreach ($members as $keyName => $member) {
            foreach ($member as $userId) {
                $data[] = [
                    'task_id' => $task->id,
                    'user_id' => $userId,
                    'role' => $keysName[$keyName],
                ];
            }
        }

        Performer::insert($data);

        return $this;
    }

    /**
     * @param IndexRequest $request
     * @return TaskKanbanResource|\Illuminate\Http\Resources\Json\AnonymousResourceCollection
     */
    public function getList(IndexRequest $request)
    {
        $data = $request->validated();

        $query = QueryBuilder::for(Task::query())
        ->allowedFilters([
            AllowedFilter::exact('type'),
            AllowedFilter::exact('status'),
            AllowedFilter::exact('priority'),
            AllowedFilter::exact('parent_id'),
            AllowedFilter::custom('role', new FilterRole()),
//            AllowedFilter::custom('title', new FilterTitle()),    //не реализовано
//            AllowedFilter::custom('sprint', new FilterSprint()),
        ]);

        $statuses = $data['status'] ?? [];
        $statuses = array_diff($statuses, [Task::STATUS_DRAFT]);  //Draft-ы тут не выводим. для Draft-ов будет отдельный метод

        if (empty($statuses)) {
            $query->whereNotIn('status', [Task::STATUS_DRAFT]);
        } else {
            $query->whereIn('status', $statuses);
        }
//        elseif ((int)$data['status'] === Task::STATUS_DRAFT) {
//            $query->author();
//        }

        if ($data['parent_id'] ?? null) {
            $query->where('parent_id', '=', $data['parent_id']);
        } else {
            $query->whereNull('parent_id');
        }
        $query->oldest();

        if ($request->isKanbanView()) {
            $query->whereIn('status', [Task::STATUS_NEW, Task::STATUS_IN_WORK, Task::STATUS_DONE]);
            $query->limit(50);
            return TaskKanbanResource::make($query->get());
        }

        $perPage = $request->has('perPage') ? ($request->get('perPage') > 0 ? $request->get('perPage', 10) : 1000000) : 10;

        $query->with('files', 'sprints', 'checklist', 'comments', 'events', 'tags', 'performers', 'user');

        $query = $query->paginate($perPage)->appends($request->query());

        //return TaskResource::collection($query);
        return $query;

    }
}
