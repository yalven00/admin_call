<?php

namespace App\Services\Tasks;

use App\Filters\Tasks\Sprints\FilterTask;
use App\Http\Resources\Task\Sprint\SprintResource;
use App\Http\Resources\Task\Sprint\SprintShortlyResource;
use App\Models\Tasks\Events\Event;
use App\Models\Tasks\Sprints\Sprint;
use App\Models\Tasks\Sprints\SprintPerformer;
use App\Models\Tasks\Task;
use Carbon\Carbon;
use Spatie\QueryBuilder\AllowedFilter;
use Spatie\QueryBuilder\QueryBuilder;
use \App\Http\Requests\Task\Sprint\IndexRequest;

class SprintService
{

    /**
     * @param IndexRequest $request
     * @return \Illuminate\Http\Resources\Json\AnonymousResourceCollection
     */
    public function getList(IndexRequest $request)
    {
        $data = $request->validated();

        $query = QueryBuilder::for(Sprint::class)
            ->allowedFilters([
                'title',
                AllowedFilter::custom('task', new FilterTask()),
            ]);

        $query->latest();

        $query = $query->paginate(100)->appends($request->query());

        return SprintShortlyResource::collection($query);
    }

    /**
     * @param Sprint $sprint
     * @return Sprint
     */
    public function finish(Sprint $sprint): Sprint
    {
        $sprint->status = Sprint::STATUS_DONE;
        $sprint->save();

        $unfinishedTasks = $sprint->tasks()
            ->whereNotIn('status', [Task::STATUS_DONE])
            ->pluck('tasks.id')
            ->toArray();

        $newSprint = $sprint->replicate();
        $newSprint->status = Sprint::STATUS_IN_WORK;
        $newSprint->start_at = Carbon::now();
        $newSprint->title .= ' новый спринт - ' . $newSprint->start_at->format('Ymd');
        $newSprint->expired_at = $newSprint->start_at->clone()->addHours($sprint->getDaysByDuration());
        $newSprint->tasks_count = count($unfinishedTasks);
        $newSprint->save();

        if ($unfinishedTasks) {
            $newSprint->tasks()->attach($unfinishedTasks);
        }

        $newSprint->save();

        return $newSprint;
    }

    /**
     * @param Sprint $sprint
     * @param array $tasks
     * @return $this
     */
    public function setTasks(Sprint $sprint, array $taskIds)
    {
        if (empty($taskIds)) {
            return $this;
        }

        $sprint->tasks()->sync($taskIds);

        return $this;
    }

    /**
     * @param Sprint $sprint
     * @param array $events
     * @return $this
     */
    public function setEvents(Sprint $sprint, array $eventIds)
    {
        if (empty($eventIds)) {
            return $this;
        }

        $sprint->events()->whereNotIn('id', $eventIds)->delete();
        foreach ($eventIds as $eventId) {
            $sprint->events()->save(Event::findOrFail($eventId));
        }

        return $this;
    }

    /**
     * @param Sprint $sprint
     * @param array $members
     * @return $this
     */
    public function setMembers(Sprint $sprint, array $members): self
    {
        if (empty($members)) {
            return $this;
        }

        SprintPerformer::where('sprint_id', $sprint->id)->delete();

        $keysName = [
            'executors' => SprintPerformer::ROLE_EXECUTOR,
            'responsible' => SprintPerformer::ROLE_RESPONSIBLE,
            'observers' => SprintPerformer::ROLE_OBSERVER,
            //'authors' => SprintPerformer::ROLE_AUTHOR
        ];

        $data = [];
        foreach ($members as $keyName => $member) {
            foreach ($member as $userId) {
                $data[] = [
                    'sprint_id' => $sprint->id,
                    'user_id' => $userId,
                    'role' => $keysName[$keyName],
                ];
            }
        }

        SprintPerformer::insert($data);

        return $this;
    }
}
