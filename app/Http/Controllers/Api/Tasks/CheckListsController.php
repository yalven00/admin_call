<?php

namespace App\Http\Controllers\Api\Tasks;

use App\Http\Controllers\Controller;
use App\Http\Requests\Task\CheckList\IndexRequest;
use App\Http\Requests\Task\CheckList\StoreRequest;
use App\Http\Requests\Task\CheckList\UpdateRequest;
use App\Http\Resources\Task\CheckListResource;
use App\Models\Tasks\CheckList;
use App\Models\Tasks\Task;
use Illuminate\Support\Facades\Auth;
use Spatie\QueryBuilder\QueryBuilder;

class CheckListsController extends Controller
{
    /**
     * Display a listing of the resource.
     * @OA\Get(
     *     path="/api/tasks/checklists",
     *     summary="-",
     *     tags={"task-checklists"},
     *     @OA\Parameter(
     *         description="ID задачи",
     *         in="query",
     *         name="task_id",
     *         required=true,
     *         @OA\Schema(type="integer"),
     *         @OA\Examples(example="integer", value="1", summary="-")
     *     ),
     *     security={
     *         {"bearerAuth": {}}
     *     },
     *     @OA\Response(
     *         response=200,
     *         description="OK",
     *         @OA\JsonContent(
     *             type="array",
     *             @OA\Items(ref="#/components/schemas/CheckList")
     *         )
     *     )
     * )
     */
    public function index(IndexRequest $request)
    {
        $data = $request->validated();
        $query = QueryBuilder::for(CheckList::class)->paginate()
            ->appends($request->query());

        return CheckListResource::collection($query);
    }

    /**
     * Store a newly created resource in storage.
     *
     * @OA\Post(
     *     path="/api/tasks/checklists",
     *     summary="Создать чеклист",
     *     tags={"task-checklists"},
     *     @OA\RequestBody(
     *         @OA\MediaType(
     *             mediaType="application/json",
     *             @OA\Schema(
     *                 required={"name", "task_id"},
     *                 @OA\Property(
     *                     property="task_id",
     *                     description="ID задачи",
     *                     type="integer",
     *                     example="1",
     *                 ),
     *                 @OA\Property(
     *                     property="is_checked",
     *                     description="Выполнено",
     *                     type="boolean",
     *                     example="false",
     *                 ),
     *                 @OA\Property(
     *                     property="name",
     *                     description="Описание",
     *                     type="string",
     *                     example="Полить цветы",
     *                 ),
     *             ),
     *         ),
     *     ),
     *     security={
     *         {"bearerAuth": {}}
     *     },
     *     @OA\Response(
     *         response=200,
     *         description="OK",
     *         @OA\JsonContent(
     *             type="object",
     *             ref="#/components/schemas/CheckList"
     *         )
     *     )
     * )
     */
    public function store(StoreRequest $request)
    {
        $data = $request->validated();
        $data['user_id'] = Auth::user()->id;
        $checkListItem = CheckList::create($data);

        return CheckListResource::make($checkListItem);
    }

    /**
     * Store a newly created resource in storage.
     *
     * @OA\Put(
     *     path="/api/tasks/checklists",
     *     summary="Обновить чеклист",
     *     tags={"task-checklists"},
     *     @OA\RequestBody(
     *         @OA\MediaType(
     *             mediaType="application/json",
     *             @OA\Schema(
     *                 @OA\Property(
     *                     property="task_id",
     *                     description="ID задачи",
     *                     type="integer",
     *                     example="1",
     *                 ),
     *                 @OA\Property(
     *                     property="is_checked",
     *                     description="Выполнено",
     *                     type="boolean",
     *                     example="false",
     *                 ),
     *                 @OA\Property(
     *                     property="name",
     *                     description="Описание",
     *                     type="string",
     *                     example="Полить цветы",
     *                 ),
     *             ),
     *         ),
     *     ),
     *     security={
     *         {"bearerAuth": {}}
     *     },
     *     @OA\Response(
     *         response=200,
     *         description="OK",
     *         @OA\JsonContent(
     *             type="object",
     *             ref="#/components/schemas/CheckList"
     *         )
     *     )
     * )
     */
    public function update(UpdateRequest $request, CheckList $checklist)
    {
        $checklist->update($request->validated());
        return CheckListResource::make($checklist);
    }

    public function destroy(CheckList $checklist)
    {
        $checklist->delete();
        return CheckListResource::make($checklist);
    }
}
