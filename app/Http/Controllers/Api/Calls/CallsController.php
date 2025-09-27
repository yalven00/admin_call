<?php

namespace App\Http\Controllers\Api\Calls;

use App\Http\Controllers\Controller;
use App\Http\Requests\Call\StoreRequest;
use App\Http\Resources\Call\CallResource;
use App\Http\Requests\Call\IndexRequest;
use App\Http\Requests\Call\UpdateRequest;
use App\Models\Calls\Call;
use Spatie\QueryBuilder\QueryBuilder;

class CallsController extends Controller
{
    /**
     * @param IndexRequest $request
     * @return \Illuminate\Http\Resources\Json\AnonymousResourceCollection
     * @OA\Get(
     *     path="/api/calls",
     *     summary="Список звонков",
     *     tags={"calls"},
     *     security={
     *         {"bearerAuth": {}}
     *     },
     *     @OA\Response(
     *         response=200,
     *         description="OK",
     *         @OA\JsonContent(
     *         )
     *     )
     * )
     */
    public function index(IndexRequest $request)
    {
        //чек прав на просмотр

//        abort_if(Gate::denies('tasks_access'), Response::HTTP_FORBIDDEN, '403 Forbidden');

        $data = $request->validated();

        $query = QueryBuilder::for(Call::where('user_id', $request->user()->id))
            ->allowedFilters(['type', 'status'])
            ->paginate()
            ->appends($request->query());

        return CallResource::collection($query);
    }

    /**
     * @param StoreRequest $request
     * @return CallResource
     * @OA\Post(
     *     path="/api/calls",
     *     summary="Добавить звонок",
     *     tags={"calls"},
     *     @OA\RequestBody(
     *         @OA\MediaType(
     *             mediaType="application/json",
     *             @OA\Schema(
     *                 @OA\Property(
     *                     property="title",
     *                     description="Заголовок",
     *                     type="string",
     *                     example="Обсудить макеты",
     *                 ),
     *                 @OA\Property(
     *                     property="description",
     *                     description="Описание",
     *                     type="string",
     *                     example="Поправить макет для страницы - контакты",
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
     *         )
     *     )
     * )
     */
    public function store(StoreRequest $request)
    {
        $data = $request->validated();
        $call = auth()->user()->calls()->create($data);

        return CallResource::make($call);
    }

    /**
     * @param Call $call
     * @return CallResource
     * @throws \Illuminate\Auth\Access\AuthorizationException
     * @OA\Get(
     *     path="/api/calls/{id}",
     *     summary="Просмотр звонка",
     *     tags={"calls"},
     *     @OA\Parameter(
     *         description="ID звонка",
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
     *         )
     *     )
     * )
     */
    public function show(Call $call)
    {
        $this->authorize('show', $call);

        return CallResource::make($call);
    }

    /**
     * @param UpdateRequest $request
     * @param Call $call
     * @return CallResource
     * @throws \Illuminate\Auth\Access\AuthorizationException
     * @OA\Put(
     *     path="/api/calls/{id}",
     *     summary="Редактировать звонок",
     *     tags={"calls"},
     *     @OA\Parameter(
     *         description="ID звонка",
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
     *                     example="Поправить макет для страницы - о компании",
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
     *         )
     *     )
     * )
     */
    public function update(UpdateRequest $request, Call $call)
    {
        $this->authorize('update', $call);

        $data = $request->validated();

        $call->update($data);

        return CallResource::make($call);
    }

    public function destroy(Call $call)
    {
        $this->authorize('destroy', $call);
    }
}
