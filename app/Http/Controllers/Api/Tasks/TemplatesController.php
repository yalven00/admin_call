<?php

namespace App\Http\Controllers\Api\Tasks;

use App\Http\Controllers\Controller;
use App\Http\Requests\BaseIndexRequest;
use App\Http\Requests\Task\Template\StoreRequest;
use App\Http\Requests\Task\Template\UpdateRequest;
use App\Http\Resources\Task\TaskTemplateResource;
use App\Models\Tasks\Template;
use Illuminate\Support\Facades\Auth;
use Spatie\QueryBuilder\QueryBuilder;

class TemplatesController extends Controller
{
    /**
     * Display a listing of the resource.
     * @OA\Get(
     *     path="/api/tasks/templates",
     *     summary="Список шаблонов",
     *     tags={"task-templates"},
     *     security={
     *         {"bearerAuth": {}}
     *     },
     *     @OA\Response(
     *         response=200,
     *         description="OK",
     *         @OA\JsonContent(
     *             type="array",
     *             @OA\Items(ref="#/components/schemas/Template")
     *         )
     *     )
     * )
     */
    public function index(BaseIndexRequest $request)
    {
        $data = $request->validated();

        $query = QueryBuilder::for(Template::class)->paginate()
            ->appends($request->query());
        return TaskTemplateResource::collection($query);
    }

    /**
     * Display the specified resource.
     * @param \App\Models\Tasks\Template $template
     *
     * @OA\Get(
     *     path="/api/tasks/templates/{id}",
     *     summary="Просмотр шаблона",
     *     tags={"task-templates"},
     *     @OA\Parameter(
     *         description="ID",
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
    public function show(Template $template)
    {
        return TaskTemplateResource::make($template);
    }

    /**
     * Store a newly created resource in storage.
     * @param \App\Http\Requests\Task\Template\StoreRequest $request
     *
     * @OA\Post(
     *     path="/api/tasks/templates",
     *     summary="Добавить шаблон",
     *     tags={"task-templates"},
     *     @OA\RequestBody(
     *         @OA\MediaType(
     *             mediaType="application/json",
     *             @OA\Schema(
     *                 required={"template", "task_id"},
     *                 @OA\Property(
     *                     property="task_id",
     *                     description="ID задачи",
     *                     type="integer",
     *                     example="1",
     *                 ),
     *                 @OA\Property(
     *                     property="template",
     *                     description="Шаблон",
     *                     type="json",
     *                     example="{}",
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
     *             ref="#/components/schemas/Template"
     *         )
     *     )
     * )
     */
    public function store(StoreRequest $request)
    {
        $data = $request->validated();
        $data['user_id'] = Auth::user()->id;
        $template = Template::create($data);

        return TaskTemplateResource::make($template);
    }

    /**
     * Update the specified resource in storage.
     *
     * @param \App\Http\Requests\Task\Template\UpdateRequest $request
     * @param \App\Models\Tasks\Template $template
     *
     * @OA\Put(
     *     path="/api/tasks/templates/{id}",
     *     summary="Редактирование шаблона",
     *     tags={"task-templates"},
     *     @OA\Parameter(
     *         description="ID шаблона",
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
     *                     property="task_id",
     *                     description="ID задачи",
     *                     type="integer",
     *                     example="1",
     *                 ),
     *                 @OA\Property(
     *                     property="template",
     *                     description="Шаблон",
     *                     type="json",
     *                     example="{}",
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
     *             ref="#/components/schemas/Template"
     *         )
     *     )
     * )
     */
    public function update(UpdateRequest $request, Template $template)
    {
        $template->update($request->validated());
        return TaskTemplateResource::make($template);
    }

    /**
     * Remove the specified resource from storage.
     * @param \App\Models\Tasks\Template $template
     *
     * @OA\Delete(
     *     path="/api/tasks/templates/{id}",
     *     summary="Удаление шаблона по Id",
     *     tags={"task-templates"},
     *     @OA\Parameter(
     *         description="ID шаблона",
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
     *             ref="#/components/schemas/Template"
     *         )
     *     )
     * )
     */
    public function destroy(Template $template)
    {
        $template->delete();
        return TaskTemplateResource::make($template);
    }
}
