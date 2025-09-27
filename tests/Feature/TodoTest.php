<?php

namespace Tests\Feature;

use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Foundation\Testing\WithFaker;
use Tests\TestCase;
use App\Models\User;
use Carbon\Carbon;
use App\Models\Todo;
use Illuminate\Testing\Fluent\AssertableJson;

class TodoTest extends TestCase
{
    /**
     * A basic feature test example.
     *
     * @return void
     */
    public function test_index()
    {
      $todos = Todo::all();  
      
        $response = $this->get('/api/todos/')
         ->assertStatus(200)
         ->assertJson([
                'code' => '200',
                'message' => 'Todo list'
            ]);

       $response->assertStatus(200);

    }
   
    public function test_for_add__todo() {

    $todo = Todo::create([
            'slug' => 'Opposite Town Hall',
            'user_id' => 2,
            'title' => 'Opposite Town Hall, Nr. Sakar II & IV, Ashram Rd, Ellisbridge, Ahmedabad, Gujarat 380006',
            'tag' => 'opposite_town_hall',
            'start_period'=> Carbon::now(),
            'end_period'=> Carbon::now(),
            'description'=>,'Opposite Town Hall, Nr. Sakar II & IV, Ashram Rd, Ellisbridge, Ahmedabad, Gujarat 38000', 
            'created_at' => Carbon::now(),
            'updated_at' => Carbon::now(),
            'deleted_at'=> Carbon::now(),
            'status' =>0,
            'expired'=>1,
        ]);

     $payload = [
            "slug" => $todo->slug,
            "user_id" => $todo->user_id,
            "title" => $todo->title,
            "tag" => $todo->tag,
            "start_period"=>$todo->start_period,
            "end_period"=>$todo->end_period,
            "description"=>$todo->description,
            "created_at" =>$todo->created_at,
            "updated_at" =>$todo->updated_at,
            "deleted_at" =>$todo->deleted_at,
            "status"=>$todo->status,
            "expired"=>$todo->expired
        ];


   $this->json('POST', 'api/todos.update', $payload, $todo->id)
            ->assertStatus(200)
            ->assertJson([
                'code' => '200',
                'message' => 'Todo created.',
            ]);

   }

   public function test_for_update__todo() {

    $todo = Todo::create([
            'slug' => 'Opposite Town Hall',
            'user_id' => 2,
            'title' => 'Opposite Town Hall, Nr. Sakar II & IV, Ashram Rd, Ellisbridge, Ahmedabad, Gujarat 380006',
            'tag' => 'opposite_town_hall',
            'start_period'=> Carbon::now(),
            'end_period'=> Carbon::now(),
            'description'=>,'Opposite Town Hall, Nr. Sakar II & IV, Ashram Rd, Ellisbridge, Ahmedabad, Gujarat 38000', 
            'created_at' => Carbon::now(),
            'updated_at' => Carbon::now(),
            'deleted_at'=> Carbon::now(),
            'status' =>0,
            'expired'=>1,
        ]);

   $payload = [
            "slug" => $todo->slug,
            "user_id" => $todo->user_id,
            "title" => $todo->title,
            "tag" => $todo->tag,
            "start_period"=>$todo->start_period,
            "end_period"=>$todo->end_period,
            "description"=>$todo->description,
            "created_at" =>$todo->created_at,
            "updated_at" =>$todo->updated_at,
            "deleted_at" =>$todo->deleted_at,
            "status"=>$todo->status,
            "expired"=>$todo->expired
        ];


  $this->json('PUT', 'api/todo/todos.update/' . $todo->id, $payload)
            ->assertStatus(200)
            ->assertJson([
                'code' => '200',
                'message' => 'Todo updated.',
            ]);
   }




    public function test_for_delete_todo() {
       
        $taskId = Todo::first();
 
        $this->json('DELETE', 'api/todo/todos.destroy' . $taskId)
            ->assertStatus(200)
            ->assertJson([
                'code' => '200',
                'message' => 'Tdod was deleted',
            ]);
    }





}
