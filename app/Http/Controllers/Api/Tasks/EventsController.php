<?php

namespace App\Http\Controllers\Api\Tasks;

use App\Http\Controllers\Controller;
use App\Http\Requests\Task\Event\StoreRequest;
use App\Http\Requests\Task\Event\IndexRequest;
use App\Http\Requests\Task\Event\UpdateRequest;
use App\Http\Resources\Task\Event\EventResource;
use App\Models\Tasks\Events\Event;
use App\Services\Tasks\EventService;
use Illuminate\Support\Facades\Auth;

//TODO: уточнить по политикам доступа и доработать
/**
 * @property EventService $service
 */
class EventsController extends Controller
{
    protected EventService $service;

    public function __construct(EventService $service)
    {
        $this->service = $service;
    }

    /**
     * @param IndexRequest $request
     * @return \Illuminate\Http\Resources\Json\AnonymousResourceCollection
     * @OA\Get(
     *     path="/api/tasks/events",
     *     summary="Список мероприятий",
     *     tags={"task-event"},
     *     security={
     *         {"bearerAuth": {}}
     *     },
     *     @OA\Parameter(
     *         description="Номер страницы",
     *         in="query",
     *         name="page",
     *         @OA\Schema(type="integer")
     *     ),
     *     @OA\Parameter(
     *         description="Количество элементов на странице",
     *         in="query",
     *         name="limit",
     *         @OA\Schema(type="integer")
     *     ),
     *     @OA\Parameter(
     *         description="Фильтр по заголовку",
     *         in="query",
     *         name="filter[title]",
     *         @OA\Schema(type="string")
     *     ),
     *     @OA\Response(
     *         response=200,
     *         description="OK",
     *         @OA\JsonContent(
     *             allOf={
     *                  @OA\Schema(
     *                      @OA\Property(
     *                          description="Список событий",
     *                          property="data",
     *                          type="array",
     *                          @OA\Items(ref="#/components/schemas/Event")
     *                      ),
     *                  ),
     *                  @OA\Schema(ref="#/components/schemas/Pagination")
     *             },
     *         )
     *     )
     * )
     */
    public function index(IndexRequest $request)
    {
        return $this->service->getList($request);
    }

    /**
     * @param StoreRequest $request
     * @return EventResource
     * @OA\Post(
     *     path="/api/tasks/events",
     *     summary="Добавить мероприятие",
     *     tags={"task-event"},
     *     @OA\RequestBody(
     *         @OA\JsonContent(ref="#/components/schemas/EventStoreRequest")
     *     ),
     *     security={
     *         {"bearerAuth": {}}
     *     },
     *     @OA\Response(
     *         response=201,
     *         description="OK",
     *         @OA\JsonContent(ref="#/components/schemas/Event")
     *     )
     * )
     */
    public function store(StoreRequest $request)
    {
        $data = $request->validated();
        $data['user_id'] = Auth::user()->id;

        $event = Event::create($data);
        is_null($data['file_ids']) ?: $event->fileAttachment()->sync($data['file_ids']);

        return EventResource::make($event);
    }

    /**
     * @param Event $event
     * @return EventResource
     * @OA\Get(
     *     path="/api/tasks/events/{id}",
     *     summary="Просмотр мероприятия",
     *     tags={"task-event"},
     *     @OA\Parameter(
     *         description="ID мероприятия",
     *         in="path",
     *         name="id",
     *         required=true,
     *         @OA\Schema(type="integer"),
     *         @OA\Examples(example="integer", value="2", summary="-"),
     *     ),
     *     security={
     *         {"bearerAuth": {}}
     *     },
     *     @OA\Response(
     *         response=200,
     *         description="OK",
     *         @OA\JsonContent(ref="#/components/schemas/Event")
     *     )
     * )
     */
    public function show(Event $event)
    {
        return EventResource::make($event);
    }

    /**
     * @param UpdateRequest $request
     * @param Event $event
     * @return EventResource
     * @OA\Put(
     *     path="/api/tasks/events/{id}",
     *     summary="Редактирование мероприятия",
     *     tags={"task-event"},
     *     @OA\Parameter(
     *         description="ID мероприятия",
     *         in="path",
     *         name="id",
     *         required=true,
     *         @OA\Schema(type="integer"),
     *         @OA\Examples(example="integer", value="2", summary="-"),
     *     ),
     *     @OA\RequestBody(
     *         @OA\JsonContent(ref="#/components/schemas/EventStoreRequest")
     *     ),
     *     security={
     *         {"bearerAuth": {}}
     *     },
     *     @OA\Response(
     *         response=200,
     *         description="OK",
     *         @OA\JsonContent(ref="#/components/schemas/Event")
     *     )
     * )
     */
    public function update(UpdateRequest $request, Event $event)
    {
        $this->authorize('update', $event);

        $data = $request->validated();
        $event->update($data);
        is_null($data['file_ids']) ?: $event->fileAttachment()->sync($data['file_ids']);

        return EventResource::make($event);
    }

    /**
     * @param Event $event
     * @return EventResource
     * @throws \Exception
     * @OA\Delete(
     *     path="/api/tasks/events/{id}",
     *     summary="Удаление мероприятия по Id",
     *     tags={"task-event"},
     *     @OA\Parameter(
     *         description="ID мероприятия",
     *         in="path",
     *         name="id",
     *         required=true,
     *         @OA\Schema(type="integer"),
     *         @OA\Examples(example="integer", value="2", summary="-")
     *     ),
     *     security={
     *         {"bearerAuth": {}}
     *     },
     *     @OA\Response(
     *         response=200,
     *         description="OK",
     *         @OA\JsonContent(ref="#/components/schemas/Event")
     *     )
     * )
     */
    public function destroy(Event $event)
    {
        $this->authorize('destroy', $event);

        $event->delete();

        return EventResource::make($event);
    }
}
