<?php

namespace Tests\Feature;

use App\Exceptions\Handler;
use App\Http\Resources\Task\TaskTagResource;
use App\Models\Tasks\Tags\Tag;
use Tests\TestCase;

class TagsTest extends TestCase
{

    public function testStoreOk()
    {
        $data = [
            'title' => $this->faker->word(),
        ];

        $this
            ->post(route('tags.store'), $data)
            ->assertStatus(201)
            ->assertJson($data);

        $this->assertDatabaseHas(Tag::tableName(), $data);
    }

    public function testShowOk()
    {
        $tag = Tag::factory()->create([
            'user_id' => $this->user->id
        ]);

        $this
            ->getJson(route('tags.show', $tag->id))
            ->assertOk()
            ->assertJson(
                json_decode(TaskTagResource::make($tag)->toJson(), true)
            );
    }

    public function testShow404()
    {
        $this
            ->getJson(route('tags.show', $this->randInt()))
            ->assertStatus(404)
            ->assertJson([
                'error' => Handler::ERROR_NO_DATA_FOUND
            ]);
    }

    public function testUpdate404()
    {
        $this
            ->putJson(route('tags.update', $this->randInt()))
            ->assertStatus(404)
            ->assertJson([
                'error' => Handler::ERROR_NO_DATA_FOUND
            ]);
    }

    public function testDestroy404()
    {
        $this
            ->deleteJson(route('tags.destroy', $this->randInt()))
            ->assertStatus(404)
            ->assertJson([
                'error' => Handler::ERROR_NO_DATA_FOUND
            ]);
    }

    /**
     * Когда будут прописаны политики сделать этот тест
     * @return void

    public function testDestroy403()
    {
        $this
            ->deleteJson(route('tags.destroy', $this->randInt()))
            ->assertStatus(403)
            ->assertJson([
                'error' => Handler::ERROR_NOT_AUTHORIZED
            ]);
    }
     */

}
