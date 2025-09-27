<?php

namespace App\Http\Controllers\Api\Tasks;

use App\Http\Controllers\Controller;
use App\Http\Requests\Task\Sprint\StoreRequest;
use App\Http\Requests\Task\Sprint\IndexRequest;
use App\Http\Requests\Task\Sprint\UpdateRequest;
use App\Http\Resources\Task\Sprint\SprintResource;
use App\Models\Tasks\Sprints\Sprint;
use App\Services\Tasks\SprintService;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

//TODO: уточнить по политикам доступа и доработать
/**
 * @property SprintService $service
 */
class SprintsController extends Controller
{
    protected SprintService $service;

    public function __construct(SprintService $service)
    {
        $this->service = $service;
    }

    /**
     * @param IndexRequest $request
     * @return \Illuminate\Http\Resources\Json\AnonymousResourceCollection
     * @OA\Get(
     *     path="/api/tasks/sprints",
     *     summary="Список спринтов",
     *     tags={"task-sprint"},
     *     security={
     *         {"bearerAuth": {}}
     *     },
     *     @OA\Parameter(
     *         description="Тип",
     *         in="query",
     *         name="view",
     *         @OA\Schema(type="string"),
     *         @OA\Examples(example="string", value="with-tasks", summary="1 вариант: with-tasks (с задачами)"),
     *     ),
     *     @OA\Parameter(
     *         description="Номер страницы",
     *         in="query",
     *         name="page",
     *         @OA\Schema(type="integer")
     *     ),
     *     @OA\Parameter(
     *         description="Фильтр по заголовку",
     *         in="query",
     *         name="filter[title]",
     *         @OA\Schema(type="string")
     *     ),
     *     @OA\Parameter(
     *         description="Фильтр по id задачи",
     *         in="query",
     *         name="filter[task]",
     *         @OA\Schema(type="integer")
     *     ),
     *     @OA\Response(
     *         response=200,
     *         description="OK",
     *         @OA\JsonContent(
     *             allOf={
     *                  @OA\Schema(
     *                      @OA\Property(
     *                          description="Список спринтов",
     *                          property="data",
     *                          type="array",
     *                          @OA\Items(ref="#/components/schemas/SprintShortlyResource")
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
     * @return SprintResource
     * @OA\Post(
     *     path="/api/tasks/sprints",
     *     summary="Добавить cпринт",
     *     tags={"task-sprint"},
     *     @OA\RequestBody(
     *         @OA\JsonContent(ref="#/components/schemas/SprintStoreRequest")
     *     ),
     *     security={
     *         {"bearerAuth": {}}
     *     },
     *     @OA\Response(
     *         response=201,
     *         description="OK",
     *         @OA\JsonContent(ref="#/components/schemas/Sprint")
     *     )
     * )
     */
    public function store(StoreRequest $request)
    {
        $data = $request->validated();
        $data['user_id'] = Auth::user()->id;

        $sprint = Sprint::create($data);

        $this->service
            ->setTasks($sprint, $data['tasks'] ?? [])
            ->setMembers($sprint, $data['performers'] ?? [])
            ->setEvents($sprint, $data['events'] ?? []);

        return SprintResource::make($sprint);
    }

    /**
     * @param int|null $id
     * @return SprintResource
     * @OA\Get(
     *     path="/api/tasks/sprints/{id}",
     *     summary="Просмотр спринта",
     *     tags={"task-sprint"},
     *     @OA\Parameter(
     *         description="ID спринта",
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
     *         @OA\JsonContent(ref="#/components/schemas/Sprint")
     *     )
     * )
     */
    public function show(?int $id = null)
    {
        $sprint = $id ? Sprint::find($id)
            : Sprint::query()->actived()->latest()->first();

        abort_if(empty($sprint), 404);

        $sprint = $sprint->reCount()->fresh();

        //чек прав на просмотр спринта

        return SprintResource::make($sprint);
    }

    /**
     * @param UpdateRequest $request
     * @param Sprint $sprint
     * @return SprintResource
     * @OA\Put(
     *     path="/api/tasks/sprints/{id}",
     *     summary="Редактирование спринта",
     *     tags={"task-sprint"},
     *     @OA\Parameter(
     *         description="ID спринта",
     *         in="path",
     *         name="id",
     *         required=true,
     *         @OA\Schema(type="integer"),
     *         @OA\Examples(example="integer", value="2", summary="-"),
     *     ),
     *     @OA\RequestBody(
     *         @OA\JsonContent(ref="#/components/schemas/SprintUpdateRequest")
     *     ),
     *     security={
     *         {"bearerAuth": {}}
     *     },
     *     @OA\Response(
     *         response=200,
     *         description="OK",
     *         @OA\JsonContent(ref="#/components/schemas/Sprint")
     *     )
     * )
     */
    public function update(UpdateRequest $request, Sprint $sprint)
    {
        $data = $request->validated();

        if ($data["status"] != Sprint::STATUS_DONE) {
            if ($data["status"] == Sprint::STATUS_IN_WORK) {
                unset($data["duration"]);
                unset($data["expired_at"]);
                unset($data["start_at"]);
            }

            $sprint->update($data);

            $this->service
                ->setTasks($sprint, $data['tasks'] ?? [])
                ->setMembers($sprint, $data['performers'] ?? [])
                ->setEvents($sprint, $data['events'] ?? []);
        }

        return SprintResource::make($sprint);
    }

    /**
     * @param Request $request
     * @param Sprint $sprint
     * @return SprintResource
     * @OA\Post(
     *     path="/api/tasks/sprint/{id}/finish",
     *     summary="Завершение спринта",
     *     tags={"task-sprint"},
     *     @OA\Parameter(
     *         description="ID спринта",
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
     *         response=201,
     *         description="OK",
     *         @OA\JsonContent(ref="#/components/schemas/Sprint")
     *     )
     * )
     */
    public function finish(Request $request, Sprint $sprint)
    {
        $sprint = $this->service->finish($sprint);

        return SprintResource::make($sprint);
    }

    /**
     * @param Sprint $sprint
     * @return SprintResource
     * @throws \Exception
     * @OA\Delete(
     *     path="/api/tasks/sprints/{id}",
     *     summary="Удаление спринта по Id",
     *     tags={"task-sprint"},
     *     @OA\Parameter(
     *         description="ID спринта",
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
     *         @OA\JsonContent(ref="#/components/schemas/Sprint")
     *     )
     * )
     */
    public function destroy(Sprint $sprint)
    {
        $sprint->delete();
        return SprintResource::make($sprint);
    }
}
