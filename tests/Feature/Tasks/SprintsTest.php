<?php

namespace Tests\Feature\Tasks;

use App\Exceptions\Handler;
use App\Models\Tasks\Events\Event;
use App\Models\Tasks\Performer;
use App\Models\Tasks\Sprints\Sprint;
use App\Models\Tasks\Sprints\SprintPerformer;
use App\Models\User;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Foundation\Testing\RefreshDatabase;
use App\Models\Tasks\Task;
use Illuminate\Support\Facades\Artisan;
use Illuminate\Support\Facades\DB;
use Illuminate\Testing\Fluent\AssertableJson;
use Tests\TestCase;

class SprintsTest extends TestCase
{
    use RefreshDatabase;
    protected Model $model;

    protected function setUp(): void
    {
        //TODO: медленно работает, часть связей надо перенести, только в нужные тесты
        parent::setUp();
        //Artisan::call('migrate:fresh');
        $this->user = $this->user();
        $this->actingAs($this->user);

        $this->model = User::factory()->has(Sprint::factory()->count(3))->create();

        $this->model->sprints()->each(function ($sprint) {
            $tasks = Task::factory()->count(3)->state(function () use($sprint) {
                return ['user_id' => $sprint->user_id];
            })->hasAttached($sprint)->create();

            SprintPerformer::factory()->count(3)->state(function () use($sprint) {
                return ['sprint_id' => $sprint->id];
            })->create();

            $tasks->each(function ($task) {
                Performer::factory()->count(3)->state(function () use($task) {
                    return ['task_id' => $task->id];
                })->create();
            });

            $user = User::factory()->create();
            SprintPerformer::factory()->state(function () use($sprint, $user) {
                return [
                    'sprint_id' => $sprint->id,
                    'user_id' => $user->id,
                    'role' => 3,
                ];
            })->create();

            $tasks->each(function ($task) use($user) {
                Performer::factory()->state(function () use($task, $user) {

                    return [
                        'task_id' => $task->id,
                        'user_id' => $user->id,
                        'role' => 3,
                    ];
                })->create();
            });
        });
    }

    public function testGetAll(): void
    {
        $response = $this->json('GET', '/api/tasks/sprints');

        //При запросе без параметров не должно быть связанных Задач
        $response->assertJson(fn (AssertableJson $json) =>
            $json->has("data", 3)
                ->has("data.0", fn ($json) => $json->has('user.id')->missing("tasks")->etc())
                ->etc()
        );
    }

    public function testGetAllWithFiltersTitle(): void
    {
        $this->model->sprints()->each(function ($sprint) {
            $response = $this->json('GET', "/api/tasks/sprints?filter[title]={$sprint->title}");
            $response->assertStatus(200);
            $response->assertJson(fn (AssertableJson $json) => $json->has("data.0")->etc());
        });
    }

    public function testGetAllWithFiltersTask(): void
    {
        $this->model->sprints()->each(function ($sprint) {
            $sprint->tasks()->each(function ($task) {
                $response = $this->json('GET', "/api/tasks/sprints?filter[task]={$task->id}");
                $response->assertJson(fn (AssertableJson $json) => $json->has("data", 1)->etc());
                return false;
            });
        });
    }

    public function testGetAllPagination(): void
    {
        //TODO: хрупкий тест, подумать по другому. Разбить на 2 теста
        $this->model = User::factory()->has(Sprint::factory()->count(910))->create();

        $response = $this->json('GET', '/api/tasks/sprints');

        $response->assertJson(fn (AssertableJson $json) =>
            $json->has("data", 100)->where("meta.last_page", 10)->etc()
        );

        $response = $this->json('GET', '/api/tasks/sprints/?page=2');
        $response->assertJson(fn (AssertableJson $json) => $json->has("data", 100)->etc());
    }

    public function testGetAllWithRelatedTasks(): void
    {
        $response = $this->json('GET', '/api/tasks/sprints?view=with-tasks');

        $response->assertJson(fn (AssertableJson $json) =>
            $json->has("data.0", fn ($json) => $json->has("tasks", 3)->etc())->etc()
        );
    }

    public function testStoreSuccess(): void
    {
        $startTime = now();

        $tasks = DB::table('tasks')->limit(2)->get()->toArray();
        $taskIds = array_column($tasks, "id");

        $users = DB::table('users')->inRandomOrder()->limit(3)->get()->toArray();
        $performers["executors"] = array_column($users, "id");
        $users = DB::table('users')->inRandomOrder()->limit(3)->get()->toArray();
        $performers["responsible"] = array_column($users, "id");
        $users = DB::table('users')->inRandomOrder()->limit(3)->get()->toArray();
        $performers["observers"] = array_column($users, "id");

        $events = Event::factory()->for($this->user)->count(3)->create();
        $eventIds = $events->pluck("id")->toArray();

        $superTask = Task::factory()->for($this->user)->create();

        $data = [
            'title' => $this->faker->words(5, true),
            'description' => $this->faker->text(),
            'status' => Sprint::STATUS_NOT_RUNNING,
            'duration' => Sprint::DURATION_WEEK,
            'start_at' => $startTime,
            'expired_at' => $startTime->clone()->addWeek(),
            'super_task_id' => $superTask->id,
            'tasks' => $taskIds,
            'events' => $eventIds,
            'performers' => $performers
        ];

        $response = $this->json('POST', '/api/tasks/sprints', $data);
        $response->assertStatus(201);

        $response->assertJson(fn (AssertableJson $json) =>
            $json->has("tasks", 2)
                ->where("superTask.id", $superTask->id)
                ->etc()
        );

        $sprint = $response->decodeResponseJson();
        $this->assertGreaterThanOrEqual(3, count($sprint["performers"]["executors"]));
        $this->assertGreaterThanOrEqual(3, count($sprint["performers"]["responsible"]));
        $this->assertGreaterThanOrEqual(3, count($sprint["performers"]["observers"]));
    }

    public function testPerformersGet(): void
    {
        $sprint = $this->model->sprints()->first();

        $performers = $this->getMembersInDb($sprint);

        $response = $this->json('GET', '/api/tasks/sprints/' . $sprint->id);
        $response->assertStatus(200);

        $response->assertJson(fn (AssertableJson $json) =>
            $json->has("performers.executors", count($performers["executors"]))
                 ->has("performers.responsible", count($performers["responsible"]))
                 ->has("performers.observers", count($performers["observers"]))
                ->etc()
        );
    }

    public function testShow404(): void
    {
        $this
            ->getJson(route('sprints.show', 100000))
            ->assertStatus(404)
            ->assertJson([
                'error' => Handler::ERROR_NO_DATA_FOUND
            ]);
    }

    public function testUpdateSuccess(): void
    {
        $sprint = $this->model->sprints()->first();

        $startTime = now();

        $tasks = DB::table('tasks')->limit(3)->get()->toArray();
        $taskIds = array_column($tasks, "id");

        $events = Event::factory()->for($this->user)->count(3)->create();
        $events->each(fn ($event) => $sprint->events()->save($event));
        $eventIds = $events->pluck("id")->toArray();
        unset($eventIds[0]);

        $users = DB::table('users')->inRandomOrder()->limit(3)->get()->toArray();
        $performers["executors"] = array_column($users, "id");
        $users = DB::table('users')->inRandomOrder()->limit(3)->get()->toArray();
        $performers["responsible"] = array_column($users, "id");
        $users = DB::table('users')->inRandomOrder()->limit(3)->get()->toArray();
        $performers["observers"] = array_column($users, "id");

        $data = [
            'title' => $this->faker->words(5, true),
            'description' => $this->faker->text(),
            'status' => Sprint::STATUS_NOT_RUNNING,
            'duration' => Sprint::DURATION_WEEK,
            'start_at' => $startTime,
            'expired_at' => $startTime->clone()->addWeek(),
            'tasks' => $taskIds,
            'events' => $eventIds,
            'performers' => $performers,
        ];

        $response = $this->json('PUT', '/api/tasks/sprints/' . $sprint->id, $data);
        $response->assertStatus(200);

        $response->assertJson(fn (AssertableJson $json) =>
            $json->has("tasks", 3)
                ->has("events", 2)
                ->etc()
        );

        $performers = $this->getMembersInDb($sprint);

        $response->assertJson(fn (AssertableJson $json) =>
        $json->has("performers.executors", count($performers["executors"]))
            ->has("performers.responsible", count($performers["responsible"]))
            ->has("performers.observers", count($performers["observers"]))
            ->etc()
        );
    }

    public function testDeleteSuccess(): void
    {
        $sprint = $this->model->sprints()->first();

        $response = $this->json('DELETE', '/api/tasks/sprints/' . $sprint->id);
        $response->assertStatus(200);

        $this->assertSoftDeleted($sprint);
    }

    public function testReCountStoryPointAndTasksDone(): void
    {
        $sprint = $this->model->sprints()->first();

        $response = $this->json('GET', '/api/tasks/sprints/' . $sprint->id);
        $response->assertStatus(200);

        $dataVerify = array_fill_keys(["tasks_done", "story_point_fact"], 0);
        $dataVerify["tasks_count"] = $sprint->tasks()->get()->count();
        $dataVerify["story_point_plan"] = $sprint->getStoryPointPlan();
        $sprint->tasks()->each(function ($task) use (&$dataVerify) {
            $task->status != Task::STATUS_DONE ?: $dataVerify["tasks_done"]++;
            $dataVerify["story_point_fact"] += $task->story_points;
        });

        $response->assertJson(fn (AssertableJson $json) =>
        $json->where("tasks_count", $dataVerify["tasks_count"])
              ->where("tasks_done", $dataVerify["tasks_done"])
              ->where("story_point_plan", $dataVerify["story_point_plan"])
              ->where("story_point_fact", $dataVerify["story_point_fact"])
            ->etc()
        );
    }

    public function testFinishSuccess(): void
    {
        $sprint = $this->model->sprints()->first();
        $tasksInOldSprint = array_filter(
            $sprint->tasks()->get()->toArray(),
            fn ($task) => $task["status"] != Task::STATUS_DONE
        );

        $response = $this->json('POST', "/api/tasks/sprints/{$sprint->id}/finish");
        $response->assertStatus(201);

        $oldSprint = Sprint::find($sprint->id);
        $this->assertEquals(SPRINT::STATUS_DONE, $oldSprint->status);

        $response->assertJson(fn (AssertableJson $json) =>
            $json->has("tasks", count($tasksInOldSprint))->etc()
        );
    }

    public function getMembersInDb(Sprint $sprint): array
    {
        $performers = array_fill_keys(["executors", "responsible", "observers"], []);
        foreach ($sprint->sprintPerformers()->get() as $performer) {
            if ($performer->role === 1 && !in_array($performer->user_id, $performers["executors"])) {
                $performers["executors"][] = $performer->user_id;
            } elseif ($performer->role === 3 && !in_array($performer->user_id, $performers["responsible"])) {
                $performers["responsible"][] = $performer->user_id;
            } elseif ($performer->role === 4 && !in_array($performer->user_id, $performers["observers"])) {
                $performers["observers"][] = $performer->user_id;
            }
        }

        foreach ($sprint->tasks()->get() as $task) {
            foreach ($task->performers()->get() as $performer) {
                if ($performer->role === 1 && !in_array($performer->user_id, $performers["executors"])) {
                    $performers["executors"][] = $performer->user_id;
                } elseif ($performer->role === 3 && !in_array($performer->user_id, $performers["responsible"])) {
                    $performers["responsible"][] = $performer->user_id;
                } elseif ($performer->role === 4 && !in_array($performer->user_id, $performers["observers"])) {
                    $performers["observers"][] = $performer->user_id;
                }
            }
        }

        return $performers;
    }
}
