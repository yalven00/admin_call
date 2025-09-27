<?php

namespace App\Services\Tasks;

use App\Http\Resources\Task\Event\EventResource;
use App\Models\Tasks\Events\Event;
use App\Models\Tasks\Sprints\Sprint;
use App\Models\Tasks\Task;
use Spatie\QueryBuilder\QueryBuilder;
use App\Http\Requests\Task\Event\IndexRequest;

class EventService
{

    /**
     * @param IndexRequest $request
     * @return \Illuminate\Http\Resources\Json\AnonymousResourceCollection
     */
    public function getList(IndexRequest $request)
    {
        $data = $request->validated();

        $query = QueryBuilder::for(Event::class)
            ->allowedFilters([
                'title',
            ]);

        $query->latest();

        $query = $query->paginate($data["limit"] ?? 100)->appends($request->query());

        return EventResource::collection($query);
    }
}
