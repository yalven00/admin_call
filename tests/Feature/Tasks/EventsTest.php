<?php

namespace Tests\Feature\Tasks;

use App\Exceptions\Handler;
use App\Models\File\File;
use App\Models\Tasks\Events\Event;
use App\Models\Tasks\Sprints\Sprint;
use App\Models\Tasks\Task;
use App\Models\User;
use Illuminate\Database\Eloquent\Collection;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Http\UploadedFile;
use Illuminate\Support\Facades\Artisan;
use Illuminate\Testing\Fluent\AssertableJson;
use Tests\TestCase;

class EventsTest extends TestCase
{
    use RefreshDatabase;
    protected Collection $events;

    protected function setUp(): void
    {
        parent::setUp();
        //Artisan::call('migrate:fresh');
        $this->user = $this->user();
        $this->actingAs($this->user);

        $user = User::factory()->create();

        $this->events = Event::factory()->for($this->user)
            ->for(Sprint::factory()->for($user))
            ->has(User::factory()->count(3))
            ->count(3)
            ->create();

        $this->events->each(function($event) {
            $attachment = (new File(UploadedFile::fake()->image($this->faker->word() . ".jpg")))->load();
            $event->fileAttachment()->attach($attachment);
        });
    }

    public function testGetAll()
    {
        $response = $this->json('GET', route('events.index'))->assertStatus(200);

        $response->assertJson(fn (AssertableJson $json) =>
            $json->has("data", 3)
                ->has("data.0", fn ($json) => $json->has('members', 3)->has("user")->has("files", "1")->etc())
                ->etc()
        );
    }

    public function testLimit()
    {
        $response = $this->json('GET', route('events.index', ["limit" => 1]))->assertStatus(200);

        $response->assertJson(fn (AssertableJson $json) =>
            $json->has("data", 1)->etc()
        );
    }

    public function testStoreSuccess()
    {
        $data = Event::factory()->definition();
        $attachment = (new File(UploadedFile::fake()->image($this->faker->word() . ".jpg")))->load();
        $data['file_ids'] = [$attachment->id];
        $data['task_id'] = "";
        $data['sprint_id'] = Sprint::all()->first()->id;

        $response = $this->json('POST', route('events.store'), $data);
        $response->assertStatus(201);

        $response->assertJson(fn (AssertableJson $json) =>
            $json->has("sprint.id")->etc()
        );
    }

    public function testStoreTaskAndSprintError()
    {
        $data = Event::factory()->definition();
        $data['task_id'] = 1;
        $data['sprint_id'] = 1;

        $this->json('POST', route('events.store'), $data)->assertStatus(400);
    }

    public function testShowSuccess()
    {
        $event = $this->events->first();

        $response = $this->json('GET', route('events.show', $event->id))->assertStatus(200);

        $response->assertJson(fn (AssertableJson $json) =>
            $json->has("sprint.id")->etc()
        );
    }

    public function testShow404(): void
    {
        $this->getJson(route('events.show', 100000))
            ->assertStatus(404)
            ->assertJson([
                'error' => Handler::ERROR_NO_DATA_FOUND
            ]);
    }

    public function testUpdateSuccessWithSprint(): void
    {
        $event = $this->events->first();
        $attachment = (new File(UploadedFile::fake()->image($this->faker->word() . ".jpg")))->load();
        $event->fileAttachment()->attach($attachment);

        //данные для обновления
        $eventArray = $event->reFresh()->toArray();
        $sprint = Sprint::factory()->for($this->user)->create();
        $attachment = (new File(UploadedFile::fake()->image($this->faker->word() . ".jpg")))->load();
        $eventArray['file_ids'] = [$attachment->id];
        $eventArray['time_start'] = $event->time_start->format('H:i');
        $eventArray['time_end'] = $event->time_end->format('H:i');
        $eventArray['sprint_id'] = $sprint->id;

        $response = $this->json('PUT', route('events.update', $event->id), $eventArray);

        $response->assertJson(fn (AssertableJson $json) =>
            $json->where("sprint.id", $sprint->id)
                 ->has("files", 1)
                 ->etc()
        );
    }

    public function testUpdateSuccessWithTask(): void
    {
        $event = $this->events->first();
        $attachment = (new File(UploadedFile::fake()->image($this->faker->word() . ".jpg")))->load();
        $event->fileAttachment()->attach($attachment);

        //данные для обновления
        $eventArray = $event->reFresh()->toArray();
        $task = Task::factory()->for($this->user)->create();
        $attachment = (new File(UploadedFile::fake()->image($this->faker->word() . ".jpg")))->load();
        $eventArray['file_ids'] = [$attachment->id];
        $eventArray['time_start'] = $event->time_start->format('H:i');
        $eventArray['time_end'] = $event->time_end->format('H:i');
        $eventArray['task_id'] = $task->id;

        $response = $this->json('PUT', route('events.update', $event->id), $eventArray);

        $response->assertJson(fn (AssertableJson $json) =>
        $json->where("task.id", $task->id)
            ->has("files", 1)
            ->etc()
        );
    }

    public function testUpdateSuccessTaskNullAndSprintNull(): void
    {
        $event = $this->events->first();
        $attachment = (new File(UploadedFile::fake()->image($this->faker->word() . ".jpg")))->load();
        $event->fileAttachment()->attach($attachment);

        //данные для обновления
        $eventArray = $event->reFresh()->toArray();
        $eventArray['file_ids'] = [];
        $eventArray['time_start'] = $event->time_start->format('H:i');
        $eventArray['time_end'] = $event->time_end->format('H:i');
        $eventArray['sprint_id'] = '';
        $eventArray['task_id'] = '';

        $response = $this->json('PUT', route('events.update', $event->id), $eventArray);
        $response->assertStatus(200);

        $response->assertJson(fn (AssertableJson $json) =>
        $json->where("sprint", null)
            ->where("task", null)
            ->has("files", 0)
            ->etc()
        );
    }

    public function testDeleteSuccess()
    {
        $event = $this->events->first();

        $this->json('DELETE', route('events.destroy', $event->id))->assertStatus(200);

        $this->assertSoftDeleted($event);
    }
}
