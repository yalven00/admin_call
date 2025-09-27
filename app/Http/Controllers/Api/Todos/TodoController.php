<?php

namespace App\Http\Controllers\Api\Todos;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Repositories\TodoRepository;
use App\Models\Todo;
use App\Http\Requests\Todo\StoreTodoRequest;
use App\Http\Requests\Todo\TodoPaginateRequest;
use Illuminate\Support\Facades\Redirect;  
use App\Services\Todo\TodoService;

/**
 * @property TodoRepository $todoRepos
 */


class TodosController extends Controller
{
/**
 * 
 * @OA\Schema(
 *     schema="TodosController",
 *     title="TodosController",
*/
 
    protected TodoService $service;

    public function __construct(TodoService $service)
    {
        $this->service = $service;
    }
 
   /**
     * @OA\Get(
     *     path="/api/todos",
     *     summary="Листинг Дел",
     *     tags={"todos"},
     *     security={
     *         {"bearerAuth": {}}
     *     },
     *     @OA\Response(
     *            response=200,
     *            description="OK",
     *            @OA\JsonContent(
     *            type="array",
     *             @OA\Items(ref="#/components/schemas/Todos")
     *    
     *      )
     *   )
     * )
  */
   public function index() {

    $todos = $this->service->GetList();

    if (!empty($todos)){
        return Redirect::back()->withErrors(['message' => ['Something wrong happened, sorry']]);
    }

    return response()->json([
        'тodos' => $тodos
    ]);

   }
 /**
     * @OA\Post(
    *     path="/api/todos.store/",
     *     summary="Создание нового Дела",
     *     tags={"todos"},
     *     @OA\RequestBody(
     *         description="Input data format",
     *         @OA\MediaType(
     *             mediaType="application/json",
     *             @OA\Schema(
     *                 type="object",
     *                 @OA\Property(
     *                     property="slug",
     *                     description="Слаг",
     *                     type="string",
     *                     @OA\Examples(example="тестовоедело")
     *                 ),
     *                 @OA\Property(
     *                     property="user_id",
     *                     description="ID Пользователя",
     *                     type="integer"
     *                     @OA\Examples(example="integer", value="1", summary="-")
     *                 ),
     * 
     * 
     *                 @OA\Property(
     *                     property="title",
     *                     description="Заголовок",
     *                     type="string"
     *                     @OA\Examples(example="Тестовое Дело")
     *                 ),
     * 
     * 
     *                 @OA\Property(
     *                     property="desription",
     *                     description="Описание",
     *                     type="string",
     *                     @OA\Examples(example="Это Тестовое Дело")
     *                 ),
     *                  
     *                  
     *                 @OA\Property(
     *                     property="tag",
     *                     description="Таг",
     *                     type="string"
     *                     @OA\Examples(example="Тестовоедело")
     *                 ),
     * 
     *                 @OA\Property(
     *                     property="start_period",
     *                     description="Дата/время начала",
     *                     type="datetime"
     *                     example="2023-01-29T14:17:21.000000Z"
     *                 ),
     * 
     *                 @OA\Property(
     *                     property="end_period",
     *                     description="Дата/время окончания",
     *                     type="datetime",
     *                     example="2023-01-29T14:17:21.000000Z"
     *                 ),
     *                 @OA\Property(
     *                     property="created_at",
     *                     description="Дата/время создания",
     *                     type="datetime",
     *                     example="2023-01-29T14:17:21.000000Z"
     *                 ),
     * 
     *                 @OA\Property(
     *                     property="updated_at",
     *                     description="Дата/время изменения",
     *                     type="datetime",
     *                     example="2023-01-29T14:17:21.000000Z"
     *                 ),
     * 
     *                  @OA\Property(
     *                     property="expired_at",
     *                     description="Дата/время пропуска",
     *                     type="datetime",
     *                     example="2023-01-29T14:17:21.000000Z"
     *                 ),
     *            
     * 
     *               @OA\Property(
     *                     property="status",
     *                     description="Статус",
     *                     @OA\Schema(type="integer"),
     *                     @OA\Examples(example="integer", value="2", summary="-"),
     *                 ),
     *  
     *               ile@OA\Property(
     *               description="Включение ежедневного напоминания",
     *                  property="is_daily_reminder",
     *                  type="tinyinteger",
     *                  example="0"
     *                  ),
     * 
     *               @OA\Property(
     *                 description="Включение еженедельного напоминания",
     *                    property="is_weekly_reminder",
     *                    type="tinyinteger",
     *                    example="0"
     *                    ),
     *   
     * 
     *               @OA\Property(
     *               description="Включение ежемесячного напоминания",
     *                   property="is_monthly_reminder",
     *                   type="tinyinteger",
     *                   example="1"
     *                   ),
     * 
     * 
     *               @OA\Property(
     *                     property="is_expired",
     *                     description="Окончено",
     *                     @OA\Schema(type="integer"),
     *                     @OA\Examples(example="integer", value="2", summary="-"),
     *                 ),
     *               @OA\Response(
     *                      response=200,
     *                      description="OK",
     *                      @OA\JsonContent(
     *                      type="array",
     *                      @OA\Items(ref="#/components/schemas/Todos")
     *    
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
   /**
     * Create New Todo 
     * @param Request $request
   */
   public function store(StoreTodoRequest $request) {

   $todo = $this->service->create($request);

    if (!empty($todo)){

        return Redirect::back()->withErrors(['message' => ['Something wrong happened, sorry']]);
    }

    return response()->json([
        'message' => "Todo saved successfully!",
        'тodo' => $тodo
    ], 200);

 }
 /**
     * @OA\Put(
    *     path="/api/todos.update/",
     *     summary=" Обновлениен существующего Дела",
     *     tags={"todos"},
     *     @OA\RequestBody(
     *         description="Input data format",
     *           @OA\MediaType(
     *             mediaType="application/json",
     *             @OA\Schema(
     *                 type="object",
     *                 @OA\Property(
     *                     property="slug",
     *                     description="Слаг",
     *                     type="string",
     *                     @OA\Examples(example="тестовоедело")
     *                 ),
     *                 @OA\Property(
     *                     property="user_id",
     *                     description="ID Пользователя",
     *                     type="integer"
     *                     @OA\Examples(example="integer", value="1", summary="-")
     *                 ),
     * 
     *                 @OA\Property(
     *                     property="title",
     *                     description="Тестовое Дело",
     *                     type="string",
     *                     @OA\Examples(example="Тестовое Дело")
     *                 ),
     *               
     *                 @OA\Property(
     *                     property="desription",
     *                     description="Описание",
     *                     type="string",
     *                     @OA\Examples(example="Это Тестовое Дело")
     *                 ),
     *                  
     *                  
     *                 @OA\Property(
     *                     property="tag",
     *                     description="Таг",
     *                     type="string",
     *                     @OA\Examples(example="тестовоедело")
     *                 ),
     * 
     *                 @OA\Property(
     *                     property="start_period",
     *                     description="Дата/время начала",
     *                     type="datetime"
     *                     example="2023-01-29T14:17:21.000000Z"
     *                 ),
     * 
     *                 @OA\Property(
     *                     property="end_period",
     *                     description="Дата/время окончания",
     *                     type="datetime",
     *                     example="2023-01-29T14:17:21.000000Z"
     *                 ),
     *                 @OA\Property(
     *                     property="created_at",
     *                     description="Дата/время создания",
     *                     type="datetime",
     *                     example="2023-01-29T14:17:21.000000Z"
     *                 ),
     * 
     *                 @OA\Property(
     *                     property="updated_at",
     *                     description="Дата/время изменения",
     *                     type="datetime",
     *                     example="2023-01-29T14:17:21.000000Z"
     *                 ),
     * 
     *                  @OA\Property(
     *                     property="expired_at",
     *                     description="Дата/время пропуска",
     *                     type="datetime",
     *                     example="2023-01-29T14:17:21.000000Z"
     *                 ),
     *            
     * 
     *               @OA\Property(
     *                     property="status",
     *                     description="Статус",
     *                     @OA\Schema(type="integer"),
     *                     @OA\Examples(example="integer", value="2", summary="-"),
     *                 ),
     *  
     *              @OA\Property(
     *               description="Включение ежедневного напоминания",
     *                  property="is_daily_reminder",
     *                  type="tinyinteger",
     *                  example="0"
     *                  ),
     * 
     *              @OA\Property(
     *                description="Включение еженедельного напоминания",
     *                    property="is_weekly_reminder",
     *                    type="tinyinteger",
     *                    example="0"
     *                    ),
     *   
     * 
     *               @OA\Property(
     *               description="Включение ежемесячного напоминания",
     *                   property="is_monthly_reminder",
     *                   type="tinyinteger",
     *                   example="1"
     *                   ),
     * 
     *               @OA\Property(
     *                     property="is_expired",
     *                     description="Окончено",
     *                     @OA\Schema(type="integer"),
     *                     @OA\Examples(example="integer", value="2", summary="-"),
     *                 ),
     * 
     *               @OA\Response(
     *                      response=200,
     *                      description="OK",
     *                      @OA\JsonContent(
     *                      type="array",
     *                      @OA\Items(ref="#/components/schemas/Todos")
     *    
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
   /**
     * 
     * Update Todo Details Data
     * @param integer $id
     * @param Request $request
    */
   public function update(StoreTodoRequest $request, $id){

   $todo = $this->service->update($request, $id);

     if (!empty($todo)){

        return Redirect::back()->withErrors(['message' => ['Something wrong happened, sorry']]);
    }

    return response()->json([
        'message' => "Todo updated successfully!",
        'todo' => $todo
    ], 200);

  }
   /**
     * @OA\Get(
     *     path="/api/todos.show/{id}",
     *     summary="Информация о Деле",
     *     tags={"todos"},
     *     @OA\Parameter(
     *         description="ID Дела",
     *         in="path",
     *         name="id",
     *         required=true,
     *         @OA\Schema(type="integer"),
     *         @OA\Examples(example="integer", value="2", summary="-"),
     *     ),
     *     security={
     *         {"bearerAuth": {}}
     *     },
     *            @OA\Response(
     *                 response=200,
     *                 description="OK",
     *                 @OA\JsonContent(
     *                  type="array",
     *                  @OA\Items(ref="#/components/schemas/Todos")
     *    
     *             )
     *         )
     *    )
     */
    /**
     * Show Details  Todo
     * @param integer $id
     */
    public function show($id){

    $todo = $this->service->getById($id);

    if (!empty($todo)){
        return Redirect::back()->withErrors(['message' => ['Something wrong happened, sorry']]);
    }

    return response()->json([
        'message' => "Show Todo by Id",
        'todo' => $todo
    ], 200);

    }
/**
     * @OA\Delete(
     *     path="/api/todos.destroy/{id}",
     *     summary="Удаление Дела",
     *     tags={"todos"},
     *     @OA\Parameter(
     *         description="ID Дела",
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
     *         response="200",
     *         description="Json"
     *     )
     * )
  */
   /**
     * Delete Todo.
     *
     * @param integer $id
    */

   public function destroy($id) {

   $todo = $this->service->delete($id);

   return response()->json([
        'message' => "Todo deleted successfully!",
    ], 200);

    }
 /**
     * @OA\Post(
     *     path="/api/todos/{id}",
     *     summary="Установка Статуса Дела",
     *     tags={"todos"},
     *     @OA\Parameter(
     *         description="ID Дела",
     *         in="path",
     *         name="id",
     *         required=true,
     *         @OA\Schema(type="integer"),
     *         @OA\Examples(example="integer", value="1",  summary="-"),
     *     ),
     *     security={
     *         {"bearerAuth": {}}
     *     },
              @OA\Response(
     *              response=200,
     *              description="OK",
     *              @OA\JsonContent(
     *              type="array",
     *              @OA\Items(ref="#/components/schemas/Todos")
     *    
     *             )
     *         )
     * )
  */
   /**
     * Set Todo Status
     *
     * @param integer $id
   */
   public function settodostatus($id)
   {

    $todo = $this->service->setStatus($id);

    if (!empty($todo)){
        return Redirect::back()->withErrors(['message' => ['Something wrong happened, sorry']]);
    }

    return response()->json([
        'message' => "Set Todo status",
        'todo' => $todo
    ], 200);

  }
        /**
     * @OA\Get(
     *      path="/api/todos.search/",
     *      tags={"todos"},
     *      summary="Поиск дела",
     *      security={
     *       {"bearerAuth": {}},
     *       {"localization": {}}
     *      },
     *      @OA\Parameter(
     *          name="paginate",
     *          description="Paginate",
     *          required=false,
     *          in="query",
     *          @OA\Schema(type="integer")
     *      ),
     *      @OA\Parameter(
     *          name="page",
     *          description="Page",
     *          required=false,
     *          in="query",
     *          @OA\Schema(type="integer")
     *      ),
     *    *     @OA\Parameter(
     *         description="Поиск  Дела",
     *         in="path",
     *         name="id",
     *         required=true,
     *         @OA\Schema(type="integer"),
     *         @OA\Examples(example="integer", value="2", summary="-"),
     *     ),
     *      @OA\Parameter(
     *          name="id",
     *          description="ID дела",
     *          required=false,
     *          @OA\Schema(type="integer"),
     *          @OA\Examples(example="integer", value="2", summary="-"),
     *      ),
     *      @OA\Parameter(
     *          name="title",
     *          description="Заголовок Дела",
     *          required=false,
     *          in="query",
     *          @OA\Schema(type="string"),
     *          @OA\Examples(example="string", value="Test Todo", summary="-"),
     *      ),
     *      @OA\Parameter(
     *          name="slug",
     *          description="Слаг Дела",
     *          required=false,
     *          in="query",
     *          @OA\Schema(type="string"),
     *          @OA\Examples(example="string", value="testodo", summary="-"),
     *      ),
     *      @OA\Parameter(
     *          name="description",
     *          description="Описание Дела",
     *          required=false,
     *          in="query",
     *          @OA\Schema(type="string"),
     *          @OA\Examples(example="string", value="Test Todo for Test", summary="-"),
     *      ),
     *     @OA\Response(
     *         response=200,
     *         description="Success",
     *         @OA\JsonContent(
     *          @OA\Property(
     *              property="data",
     *              type="array",
     *              @OA\Items(ref="#/components/schemas/Todo"),
     *          ),
     *        ),
     *     ),
     *     @OA\Response(
     *          response=401,
     *          description="Authorization error",
     *     ),
     *     @OA\Response(
     *          response=422,
     *          description="Validation error",
     *          @OA\JsonContent(
     *           @OA\Property(
     *              property="errors",
     *              type="array",
     *              @OA\Items(
     *              @OA\Property(
     *                  property="paginate",
     *                  type="integer",
     *                  example="The paginate must be an integer.",
     *              ),
     *              @OA\Property(
     *                  property="page",
     *                  type="integer",
     *                  example="The page must be an integer.",
     *              ),
     *              ),
     *           ),
     *          ),
     *     ),
     * )
     * 
     *    *
    * @param PaginateRequest $request
     * @return TodoCollection
     */

   public function getSearch(TodoPaginateRequest $request) 
   {
   
    $response = $this->service->search($request, Todo::query());
    return new Todocollection($response->paginate($request->get('paginate')));

    }


}
