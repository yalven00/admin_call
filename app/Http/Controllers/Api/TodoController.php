<?php

namespace App\Http\Controllers\Api\Todo;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Repositories\TodoRepository;
use App\Models\Todo;
use App\Http\Requests\Todo\StoreTodoRequest;
  

/**
 * @property TodoRepository $todoRepos
 */


class TodoController extends Controller
{
/**
 * 
 * @OA\Schema(
 *     schema="TodoController",
 *     title="TodoController",
*/
    protected $todoRepos;


    public function __construct(TodoRepository $todoRepos) {

        $this->todoRepos = $todoRepos;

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
     *         response="200",
     *         description="The data"
     *     )
     * )
  */
   public function index() {

    $todos = $this->todoRepos->getListTodo();

    return response()->json([
        'тodos' => $тodos
    ]);

   }
 /**
     * @OA\Post(
    *     path="/api/todos.store/",
     *     summary="Создание нового Дела",
     *     tags={"todo store"},
     *     @OA\RequestBody(
     *         description="Input data format",
     *         @OA\MediaType(
     *             mediaType="application/x-www-form-urlencoded",
     *             @OA\Schema(
     *                 type="object",
     *                 @OA\Property(
     *                     property="slug",
     *                     description="Slug",
     *                     type="string",
     *                 ),
     *                 @OA\Property(
     *                     property="user_id",
     *                     description="user id",
     *                     type="integer"
     *                 ),
     * 
     *                 @OA\Property(
     *                     property="title",
     *                     description="title",
     *                     type="string"
     *                 ),
     *                  
     *                 @OA\Property(
     *                     property="tag",
     *                     description="tag",
     *                     type="string"
     *                 ),
     * 
     *                 @OA\Property(
     *                     property="start_period",
     *                     description="start period",
     *                     type="datetime"
     *                 ),
     * 
     *                 @OA\Property(
     *                     property="end_period",
     *                     description="end_period",
     *                     type="datetime"
     *                 ),
     *                 @OA\Property(
     *                     property="created_at",
     *                     description="created_at",
     *                     type="datetime"
     *                 ),
     * 
     *                 @OA\Property(
     *                     property="updated_at",
     *                     description="updated_at",
     *                     type="datetime"
     *                 ),
     * 
     *               @OA\Property(
     *                     property="status",
     *                     description="status",
     *                     type="tynyint"
     *                 ),
     *  
     * 
     *                  @OA\Property(
     *                     property="expired",
     *                     description="expired",
     *                     type="datetime"
     *                 ),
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

   $todo = $this->todoRepos->createTodo($request);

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
     *     tags={"todo update"},
     *     @OA\RequestBody(
     *         description="Input data format",
     *         @OA\MediaType(
     *             mediaType="application/x-www-form-urlencoded",
     *             @OA\Schema(
     *                 type="object",
     *                 @OA\Property(
     *                     property="slug",
     *                     description="Slug",
     *                     type="string",
     *                 ),
     *                 @OA\Property(
     *                     property="user_id",
     *                     description="user id",
     *                     type="integer"
     *                 ),
     * 
     *                 @OA\Property(
     *                     property="title",
     *                     description="title",
     *                     type="string"
     *                 ),
     *                  
     *                 @OA\Property(
     *                     property="tag",
     *                     description="tag",
     *                     type="string"
     *                 ),
     * 
     *                 @OA\Property(
     *                     property="start_period",
     *                     description="start period",
     *                     type="datetime"
     *                 ),
     * 
     *                 @OA\Property(
     *                     property="end_period",
     *                     description="end_period",
     *                     type="datetime"
     *                 ),
     *                 @OA\Property(
     *                     property="created_at",
     *                     description="created_at",
     *                     type="datetime"
     *                 ),
     * 
     *                 @OA\Property(
     *                     property="updated_at",
     *                     description="updated_at",
     *                     type="datetime"
     *                 ),
     * 
     *               @OA\Property(
     *                     property="status",
     *                     description="status",
     *                     type="tynyint"
     *                 ),
     *  
     *               @OA\Property(
     *                     property="expired",
     *                     description="expired",
     *                     type="datetime"
     *                 ),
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

   $todo = $this->todoRepos->updateTodo($request, $id);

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
     *     tags={"user"},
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
     *         description="The data"
     *     )
     * )
     */
    /**
     * Show Details  Todo
     * @param integer $id
     */
    public function show($id){

    $todo = $this->todoRepos->getTodoById($id);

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
     *     tags={"todo"},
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
     *         description="The data"
     *     )
     * )
  */
   /**
     * Delete Todo.
     *
     * @param integer $id
    */

   public function destroy($id) {

   $todo = $this->todoRepos->deleteTodo($id);

   return response()->json([
        'message' => "Todo deleted successfully!",
    ], 200);

    }
 /**
     * @OA\Get(
     *     path="/api/todos.settodostatus/{id}",
     *     summary="Установка Статуса Дела",
     *     tags={"todo"},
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
     *         description="The data"
     *     )
     * )
  */
   /**
     * Set Todo Status
     *
     * @param integer $id
   */
   public function settodostatus($id){

    $todo = $this->todoRepos->setStatus($id);

    if (!empty($todo)){
        return Redirect::back()->withErrors(['message' => ['Something wrong happened, sorry']]);
    }

    return response()->json([
        'message' => "Set Todo status",
        'todo' => $todo
    ], 200);

  }

}
