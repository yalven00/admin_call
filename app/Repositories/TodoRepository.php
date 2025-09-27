<?php

namespace App\Repositories;
use App\Models\Todo\Todo;
use Illuminate\Contracts\Pagination\LengthAwarePaginator;
use Illuminate\Pipeline\Pipeline;
use Illuminate\Http\Request;

/**
 * Repository TodoRepository
 */

class TodoRepository implements BaseRepositoryInterface
{


  public function model(): string
    {
        return Todo::class;
    }


   public function getListTodo(): LengthAwarePaginator 
    {
        
        $todos = app(Todo::class)
            ->send($this->query())
            ->thenReturn();

        return $todos->paginate(20);

    }


    public function get(int $id): Todo
    {
        return $this->query()
            ->where('id', $id)
            ->first();
    }


    public function create(array $data): Todo
    {
        return $this->query()->create($data);
    }


    public function update(int $id, array $data): void
    {
        $this->query()
            ->where('id', '=', $id)
            ->update($data);
    }

    public function delete(int $id): void
    {
        $this->query()
            ->where('id', '=', $id)
            ->delete();
    }


    public function  setStatus(int $status): void
    {
   
        $this->query()
            ->where('status', '=', $status)
            ->update($data);
    }


}