<?php

namespace Tests\Feature;

use App\Exceptions\Handler;
use App\Http\Resources\Task\TaskResource;
use App\Models\Tasks\Performer;
use App\Models\Tasks\Task;
use Tests\TestCase;

class TasksTest extends TestCase
{

    public function testStoreOk()
    {
        $data = [
            'title' => $this->faker->words(5, true),
            'description' => $this->faker->text(),
            'type' => Task::TYPE_TASK,
            'status' => Task::STATUS_NEW,
            'priority' => Task::PRIORITY_HIGH,
            'performers' => [
                [
                    'user_id' => $this->user->id,
                    'role' => Performer::ROLE_EXECUTOR,
                ]
            ],
        ];

        $request = $this
            ->post(route('tasks.store'), $data);
        $request->assertStatus(201);

        $content = json_decode($request->getContent(), true);

        foreach (array_keys($data) + [
            'performers',
            'histories',
        ] as $field) {
            $this->assertArrayHasKey($field, $content);
        }
    }

    public function testShowOk()
    {
        $task = Task::factory()->create([
            'user_id' => $this->user->id
        ]);

        $this
            ->getJson(route('tasks.show', $task->id))
            ->assertOk()
            ->assertJson(
                json_decode(TaskResource::make($task)->toJson(), true)
            );
    }

    public function testShow404()
    {
        $this
            ->getJson(route('tasks.show', $this->randInt()))
            ->assertStatus(404)
            ->assertJson([
                'error' => Handler::ERROR_NO_DATA_FOUND
            ]);
    }

    public function testUpdate404()
    {
        $this
            ->putJson(route('tasks.update', $this->randInt()))
            ->assertStatus(404)
            ->assertJson([
                'error' => Handler::ERROR_NO_DATA_FOUND
            ]);
    }

    public function testDestroy404()
    {
        $this
            ->deleteJson(route('tasks.destroy', $this->randInt()))
            ->assertStatus(404)
            ->assertJson([
                'error' => Handler::ERROR_NO_DATA_FOUND
            ]);
    }

    /**
     * Когда будут прописаны политики сделать этот тест
     * @return void
     *
     * public function testDestroy403()
     * {
     * $this
     * ->deleteJson(route('tasks.destroy', $this->randInt()))
     * ->assertStatus(403)
     * ->assertJson([
     * 'error' => Handler::ERROR_NOT_AUTHORIZED
     * ]);
     * }
     */

}
