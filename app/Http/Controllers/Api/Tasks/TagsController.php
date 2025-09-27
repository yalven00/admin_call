<?php

namespace App\Http\Controllers\Api\Tasks;

use App\Http\Controllers\Controller;
use App\Http\Requests\BaseIndexRequest;
use App\Http\Requests\Task\Tag\StoreRequest;
use App\Http\Requests\Task\IndexRequest;
use App\Http\Requests\Task\Tag\UpdateRequest;
use App\Http\Resources\Task\TaskTagResource;
use App\Models\Tasks\Tags\Tag;
use Illuminate\Support\Facades\Auth;
use Spatie\QueryBuilder\QueryBuilder;

class TagsController extends Controller
{

    /**
     * @param BaseIndexRequest $request
     * @return \Illuminate\Http\Resources\Json\AnonymousResourceCollection
     * @OA\Get(
     *     path="/api/tasks/tags",
     *     summary="Список тегов",
     *     tags={"task-tags"},
     *     security={
     *         {"bearerAuth": {}}
     *     },
     *     @OA\Response(
     *         response=200,
     *         description="OK",
     *         @OA\JsonContent(
     *             type="array",
     *             @OA\Items(ref="#/components/schemas/Tag")
     *         )
     *     )
     * )
     */
    public function index(BaseIndexRequest $request)
    {
        $data = $request->validated();

        $query = QueryBuilder::for(Tag::class)
            ->allowedFilters(['title'])
            ->paginate()
            ->appends($request->query());

        return TaskTagResource::collection($query);
    }

    /**
     * @param StoreRequest $request
     * @return TaskTagResource
     * @OA\Post(
     *     path="/api/tasks/tags",
     *     summary="Добавить тег",
     *     tags={"task-tags"},
     *     @OA\RequestBody(
     *         @OA\MediaType(
     *             mediaType="application/json",
     *             @OA\Schema(
     *                 required={"title"},
     *                 @OA\Property(
     *                     property="title",
     *                     description="Заголовок",
     *                     type="string",
     *                     example="Дизайн",
     *                 ),
     *                 @OA\Property(
     *                     property="description",
     *                     description="Описание",
     *                     type="string",
     *                     example="Для дизайнера",
     *                 ),
     *                 @OA\Property(
     *                     property="status",
     *                     description="Статус",
     *                     type="integer",
     *                     example="1",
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
     *             ref="#/components/schemas/Tag"
     *         )
     *     )
     * )
     */
    public function store(StoreRequest $request)
    {
        //чек прав на создание тегов

        $data = $request->validated();
        $data['user_id'] = Auth::user()->id;
        $tag = Tag::create($data);

        return TaskTagResource::make($tag);
    }

    /**
     * @param Tag $tag
     * @return TaskTagResource
     * @OA\Get(
     *     path="/api/tasks/tags/{id}",
     *     summary="Просмотр тега",
     *     tags={"task-tags"},
     *     @OA\Parameter(
     *         description="ID тега",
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
     *         @OA\JsonContent(
     *             type="object",
     *             ref="#/components/schemas/Tag"
     *         )
     *     )
     * )
     */
    public function show(Tag $tag)
    {
        //чек прав на просмотр тега
        return TaskTagResource::make($tag);
    }

    /**
     * @param StoreRequest $request
     * @param Tag $tag
     * @return TaskTagResource
     * @OA\Put(
     *     path="/api/tasks/tags/{id}",
     *     summary="Редактирование тега",
     *     tags={"task-tags"},
     *     @OA\Parameter(
     *         description="ID тега",
     *         in="path",
     *         name="id",
     *         required=true,
     *         @OA\Schema(type="integer"),
     *         @OA\Examples(example="integer", value="2", summary="-"),
     *     ),
     *     @OA\RequestBody(
     *         @OA\MediaType(
     *             mediaType="application/json",
     *             @OA\Schema(
     *                 @OA\Property(
     *                     property="title",
     *                     description="Заголовок",
     *                     type="string",
     *                     example="Программирование",
     *                 ),
     *                 @OA\Property(
     *                     property="description",
     *                     description="Описание",
     *                     type="string",
     *                     example="Для разработчиков",
     *                 ),
     *                 @OA\Property(
     *                     property="status",
     *                     description="Статус",
     *                     type="integer",
     *                     example="1",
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
     *             ref="#/components/schemas/Tag"
     *         )
     *     )
     * )
     */
    public function update(UpdateRequest $request, Tag $tag)
    {
        //чек прав на редактирование тега

        $tag->update($request->validated());

        return TaskTagResource::make($tag);
    }

    /**
     * @param Tag $tag
     * @return TaskTagResource
     * @throws \Exception
     * @OA\Delete(
     *     path="/api/tasks/tags/{id}",
     *     summary="Удаление тега по Id",
     *     tags={"task-tags"},
     *     @OA\Parameter(
     *         description="ID тега",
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
     *             ref="#/components/schemas/Tag"
     *         )
     *     )
     * )
     */
    public function destroy(Tag $tag)
    {
        //чек прав на удаление задачи
        $tag->delete();
        return TaskTagResource::make($tag);
    }
}
