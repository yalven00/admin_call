<?php

namespace App\Http\Controllers\Api\Tasks;

use App\Http\Controllers\Controller;
use App\Http\Requests\Task\IndexRequest;
use App\Http\Requests\Task\StoreRequest;
use App\Http\Requests\Task\UpdateRequest;
use App\Http\Resources\Task\TaskResource;
use App\Models\Tasks\Task;
use App\Services\Tasks\TaskService;

/**
 * @property TaskService $service
 */
class TasksController extends Controller
{

    protected TaskService $service;

    public function __construct(TaskService $service)
    {
        $this->service = $service;
    }

    /**
     * @param IndexRequest $request
     * @return \Illuminate\Http\Resources\Json\AnonymousResourceCollection
     * @OA\Get(
     *     path="/api/tasks",
     *     summary="Список задач",
     *     tags={"tasks"},
     *     @OA\Parameter(
     *         description="ID родительской задачи",
     *         in="query",
     *         name="parent_id",
     *         @OA\Schema(type="integer"),
     *         @OA\Examples(example="integer", value="7", summary="-")
     *     ),
     *     @OA\Parameter(
     *         description="Тип задачи",
     *         in="query",
     *         name="type",
     *         @OA\Schema(type="integer"),
     *         @OA\Examples(example="integer", value="1", summary="-")
     *     ),
     *     @OA\Parameter(
     *         description="Фильтр по роли",
     *         in="query",
     *         name="role",
     *         @OA\Schema(type="integer"),
     *         @OA\Examples(example="integer", value="1", summary="-")
     *     ),
     *     @OA\Parameter(
     *         description="Статус задачи",
     *         in="query",
     *         name="status",
     *         @OA\Schema(type="array", @OA\Items(type="integer", example="1"))
     *     ),
     *     @OA\Parameter(
     *         description="Приоритет задачи",
     *         in="query",
     *         name="priority",
     *         @OA\Schema(type="array", @OA\Items(type="integer", example="1"))
     *     ),
     *     security={
     *         {"bearerAuth": {}}
     *     },
     *     @OA\Response(
     *         response=200,
     *         description="OK",
     *         @OA\JsonContent(
     *             type="array",
     *             @OA\Items(ref="#/components/schemas/Task")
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
     * @return TaskResource
     * @OA\Post(
     *     path="/api/tasks",
     *     summary="Добавить задачу",
     *     tags={"tasks"},
     *     @OA\RequestBody(
     *         @OA\MediaType(
     *             mediaType="application/json",
     *             @OA\Schema(
     *                 required={"title", "description"},
     *                 @OA\Property(
     *                     property="title",
     *                     description="Заголовок",
     *                     type="string",
     *                     example="Поправить макет",
     *                 ),
     *                 @OA\Property(
     *                     property="description",
     *                     description="Описание",
     *                     type="string",
     *                     example="Поправить макет для страницы - контакты",
     *                 ),
     *                 @OA\Property(
     *                     property="type",
     *                     description="Тип (1 - задача, 2 - документ)",
     *                     type="integer",
     *                     example="1"
     *                 ),
     *                 @OA\Property(
     *                     property="start_at",
     *                     description="Дата/время начала",
     *                     type="DateTime",
     *                     example="2023-01-29T14:17:21.000000Z"
     *                 ),
     *                 @OA\Property(
     *                     property="expired_at",
     *                     description="Дата/время окончания",
     *                     type="DateTime",
     *                     example="2023-01-29T14:17:21.000000Z"
     *                 ),
     *                 @OA\Property(
     *                     property="status",
     *                     description="Статус",
     *                     type="integer",
     *                     example="2",
     *                 ),
     *                 @OA\Property(
     *                     property="parent_id",
     *                     description="Id родителя, используется при создании под задачи",
     *                     type="integer",
     *                     example="0",
     *                 ),
     *                 @OA\Property(
     *                      property="priority",
     *                      description="Приоритет (1 - Низкий, 2 - Средний, 3 - Высокий)",
     *                      type="integer",
     *                      example="2"
     *                 ),
     *                 @OA\Property(
     *                     property="chat_comment_id",
     *                     description="Связь с соощением из чата, из которого создана задача",
     *                     type="integer",
     *                     example="21",
     *                 ),
     *                 @OA\Property(
     *                     property="template_id",
     *                     description="Id шаблона",
     *                     type="integer",
     *                     example="2",
     *                 ),
     *                @OA\Property(
     *                     property="sprint_id",
     *                     description="ID спринта",
     *                     type="integer",
     *                     example="2",
     *                 ),
     *                @OA\Property(
     *                     property="is_attach_sprint",
     *                     description="is_attach_sprint",
     *                     type="boolean",
     *                     example="true",
     *                 ),
     *                @OA\Property(
     *                     property="story_points",
     *                     description="Стори поинты",
     *                     type="integer",
     *                     example="1",
     *                 ),
     *                @OA\Property(
     *                     property="duration",
     *                     description="Длительность (1 - 1 неделя, 2 - 2 недели, 3 - 4 недели, 4 - Пользовательская)",
     *                     type="integer",
     *                     example="1",
     *                 ),
     *                 @OA\Property(
     *                     property="tags",
     *                     description="Список идендификаторов тегов",
     *                     type="array",
     *                     @OA\Items(type="integer"),
     *                     example="[1,2,3]",
     *                 ),
     *                 @OA\Property(
     *                     property="sub_tasks",
     *                     description="Список подзадач",
     *                     type="array",
     *                     @OA\Items(type="integer")
     *                 ),
     *                 @OA\Property(
     *                     property="events",
     *                     description="Список мероприятий",
     *                     type="array",
     *                     @OA\Items(type="integer")
     *                 ),
     *                 @OA\Property(
     *                     property="files_ids",
     *                     description="Список подзадач",
     *                     type="array",
     *                     @OA\Items(type="integer")
     *                 ),
     *                 @OA\Property(
     *                     property="members",
     *                     description="Установка ответственных/исполнителей",
     *                     type="object",
     *                     ref="#/components/schemas/Members"
     *                 )
     *             )
     *         )
     *     ),
     *     security={
     *         {"bearerAuth": {}}
     *     },
     *     @OA\Response(
     *         response=200,
     *         description="OK",
     *         @OA\JsonContent(
     *             type="object",
     *             ref="#/components/schemas/Task"
     *         )
     *     )
     * )
     * @OA\Schema(
     *      schema="Members",
     *      title="Ответственные/исполнители",
     * 	    @OA\Property(
     *            property="executors",
     *            type="array",
     *            @OA\Items(type="integer")
     *        ),
     * 	    @OA\Property(
     *            property="responsible",
     *            type="array",
     *            @OA\Items(type="integer")
     *        ),
     * 	    @OA\Property(
     *            property="observers",
     *            type="array",
     *            @OA\Items(type="integer")
     *        ),
     * )
     */
    public function store(StoreRequest $request)
    {
        //чек прав на создание задачи
        $data = $request->validated();
        $task = auth()->user()->tasks()->create($data);

        $this->service->setRelations($task, $data);

        return TaskResource::make($task);
    }

    /**
     * @param Task $task
     * @return TaskResource
     * @throws \Illuminate\Auth\Access\AuthorizationException
     * @OA\Get(
     *     path="/api/tasks/{id}",
     *     summary="Просмотр задачи",
     *     tags={"tasks"},
     *     @OA\Parameter(
     *         description="ID задачи",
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
     *         @OA\JsonContent(
     *             type="object",
     *             ref="#/components/schemas/Task"
     *         )
     *     )
     * )
     */
    public function show(Task $task)
    {
        $this->authorize('show', $task);

        $task->load(['parent', 'performers', 'performers.user', 'commentAttachment', 'commentAttachment.user', 'events']);

        return TaskResource::make($task);
    }

    /**
     * @param UpdateRequest $request
     * @param Task $task
     * @return TaskResource
     * @throws \Illuminate\Auth\Access\AuthorizationException
     * @OA\Put(
     *     path="/api/tasks/{id}",
     *     summary="Редактировать задачу",
     *     tags={"tasks"},
     *     @OA\Parameter(
     *         description="ID задачи",
     *         in="path",
     *         name="id",
     *         required=true,
     *         @OA\Schema(type="integer"),
     *         @OA\Examples(example="integer", value="2", summary="-")
     *     ),
     *     @OA\RequestBody(
     *         @OA\MediaType(
     *             mediaType="application/json",
     *             @OA\Schema(
     *                 @OA\Property(
     *                     property="title",
     *                     description="Заголовок",
     *                     type="string",
     *                     example="Поправить макет",
     *                 ),
     *                 @OA\Property(
     *                     property="description",
     *                     description="Описание",
     *                     type="string",
     *                     example="Поправить макет для страницы - контакты",
     *                 ),
     *                 @OA\Property(
     *                     property="type",
     *                     description="Тип (1 - задача, 2 - документ)",
     *                     type="integer",
     *                     example="1"
     *                 ),
     *                 @OA\Property(
     *                     property="start_at",
     *                     description="Дата/время начала",
     *                     type="DateTime",
     *                     example="2023-01-29T14:17:21.000000Z"
     *                 ),
     *                 @OA\Property(
     *                     property="expired_at",
     *                     description="Дата/время окончания",
     *                     type="DateTime",
     *                     example="2023-01-29T14:17:21.000000Z"
     *                 ),
     *                 @OA\Property(
     *                     property="status",
     *                     description="Статус",
     *                     type="integer",
     *                     example="1",
     *                 ),
     *                 @OA\Property(
     *                     property="parent_id",
     *                     description="Id родителя, используется при создании под задачи",
     *                     type="integer",
     *                     example="5",
     *                 ),
     *                 @OA\Property(
     *                      property="priority",
     *                      description="Приоритет (1 - Низкий, 2 - Средний, 3 - Высокий)",
     *                      type="integer",
     *                      example="2"
     *                 ),
     *                @OA\Property(
     *                     property="sprint_id",
     *                     description="ID спринта",
     *                     type="integer",
     *                 ),
     *                @OA\Property(
     *                     property="is_attach_sprint",
     *                     description="is_attach_sprint",
     *                     type="boolean",
     *                 ),
     *                @OA\Property(
     *                     property="story_points",
     *                     description="Стори поинты",
     *                     type="integer",
     *                     example="1",
     *                 ),
     *                @OA\Property(
     *                     property="duration",
     *                     description="Длительность (1 - 1 неделя, 2 - 2 недели, 3 - 4 недели, 4 - Пользовательская)",
     *                     type="integer",
     *                     example="1",
     *                 ),
     *                 @OA\Property(
     *                     property="tags",
     *                     description="Список идендификаторов тегов",
     *                     type="array",
     *                     @OA\Items(type="integer"),
     *                     example="[1,2,3]",
     *                 ),
     *                 @OA\Property(
     *                     property="sub_tasks",
     *                     description="Список подзадач",
     *                     type="array",
     *                     @OA\Items(type="integer")
     *                 ),
     *                 @OA\Property(
     *                     property="events",
     *                     description="Список мероприятий",
     *                     type="array",
     *                     @OA\Items(type="integer")
     *                 ),
     *                 @OA\Property(
     *                     property="files_ids",
     *                     description="Список подзадач",
     *                     type="array",
     *                     @OA\Items(type="integer")
     *                 ),
     *                 @OA\Property(
     *                     property="members",
     *                     description="Установка ответственных/исполнителей",
     *                     type="object",
     *                     ref="#/components/schemas/Members"
     *                 )
     *             )
     *         )
     *     ),
     *     security={
     *         {"bearerAuth": {}}
     *     },
     *     @OA\Response(
     *         response=200,
     *         description="OK",
     *         @OA\JsonContent(
     *             type="object",
     *             ref="#/components/schemas/Task"
     *         )
     *     )
     * )
     */
    public function update(UpdateRequest $request, Task $task)
    {
//        $this->authorize('update', $task);

        $data = $request->validated();
        $task->update($data);
        $this->service->setRelations($task, $data);

        return TaskResource::make($task);
    }

    /**
     * @param Task $task
     * @return TaskResource
     * @throws \Exception
     * @OA\Delete(
     *     path="/api/tasks/{id}",
     *     summary="Удаление задачи по Id",
     *     tags={"tasks"},
     *     @OA\Parameter(
     *         description="ID задачи",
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
     *         @OA\JsonContent(
     *             type="object",
     *             ref="#/components/schemas/Task"
     *         )
     *     )
     * )
     */
    public function destroy(Task $task)
    {
        $this->authorize('destroy', $task);
        $task->delete();
        return TaskResource::make($task);
    }
}
