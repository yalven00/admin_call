<?php


namespace App\Services;

use App\Models\Todo;
use App\Repositories\TodoRepository;
use App\Http\Requests\TodoPaginateRequest;
use App\Http\Requests\Todo\StoreTodoRequest;
use Illuminate\Http\Request;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Contracts\Pagination\LengthAwarePaginator;
use Symfony\Component\HttpKernel\Exception\NotFoundHttpException;

class TodoService
{
    private TodoRepository $todoRepository;

    public function __construct( TodoRepository $todoRepository)
    {
        $this->todoRepository = $todoRepository;
    }



    public function getById(int $id): LengthAwarePaginator
    {
      return $this->todoRepository->get($id);
        
    }


    public function setStatus(int $status): Todo 
    {

     return $this->todoRepository->setStatus($status);

    }


    public function GetList(): void
    {

     return $this->todoRepository->getListTodo();

    }


    public function search(Request $request, Builder $query)
    {
        if(!is_null($id = $request->id)) {
            $query->where('id', '=', $id);
        }
        if(!is_null($title = $request->title)) {
            $query->where('title', 'LIKE', '%'.$title.'%');
        }
        if(!is_null($slug = $request->slug) {
            $query->where('slug', '=', $slug);
        }      
        if(!is_null($description = $request->description) {
            $query->where('description', '=', $description);
        }

        return $query;
    }


    public function create(StoreTodoRequest $request): Todo
    {
        $data = $request->all();
        return $this->todoRepository->create($data);
    }


    public function update(int $id,StoreTodoRequest $request): Todo
    {
      $data =[
              'id' => $id,
              'slug' => $request->slug,
              'user_id' = $request->user_id,
              'tag' = $request->tag,
              'start_period' = $request->start_period,
              'end_period' = $request->end_period,
              'description' = $request->description,
              'created_at' = $request->created_at
              'updated_at' = $request->updated_at,
              'deleted_at' = $request->deleted_at,
              'expired_at' = $request->expired_at,
              'status' = $request->status,
              'is_expired '= $request->is_expired,
              'is_daily_reminder' = $request->is_daily_reminder,
              'is_weekly_reminder' = $request->is_weekly_reminder,
              'is_monthly_reminder'= $request->is_monthly_reminder
           ];
   
        return $this->todoRepository->update($data);

    }


    public function delete(int $id): void
    {
        $todo = $this->todoRepository->get($id);

        if(!$todo){
            throw new NotFoundHttpException("Invalid Todo ID");
        }
    
        $this->todoRepository->delete($id);
    }

}
