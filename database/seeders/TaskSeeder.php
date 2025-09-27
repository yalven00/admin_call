<?php

namespace Database\Seeders;

use App\Models\Comment\Comment;
use App\Models\Tasks\Events\Event;
use App\Models\Tasks\Sprints\Sprint;
use App\Models\Tasks\Tags\Tag;
use App\Models\Tasks\Task;
use App\Models\User;
use Illuminate\Database\Seeder;

/**
 * Class TaskSeeder
 */
class TaskSeeder extends Seeder
{

    public function run()
    {
        $this->sprints();

        $this->parents();

        $this->tags();

        $this->comments();

//        $this->events();
    }

    private function tags(): void
    {
        $tags = Tag::factory()->count(5)->create();

        Task::factory()->count(5)->create()->each(function (Task $task) use ($tags) {
            $task->tags()->saveMany($tags);
        });
    }

    private function parents(): void
    {
        //1й-ный уровень вл-ти
        Task::factory()->count(2)->create()->each(function (Task $task) {
            Task::factory()->count(random_int(1, 3))->create([
                'parent_id' => $task->id
            ]);
        });

        //2й-ной уровень вл-ти
        $task = Task::factory()->create();

        Task::factory()->count(2)->create([
            'parent_id' => $task->id
        ])->each(function (Task $task) {
            Task::factory()->count(random_int(1, 3))->create([
                'parent_id' => $task->id
            ]);
        });

        //3й-ной уровень вл-ти
        $task = Task::factory()->create();

        Task::factory()->count(2)->create([
            'parent_id' => $task->id
        ])->each(function (Task $task) {
            Task::factory()->count(random_int(1, 2))->create([
                'parent_id' => $task->id
            ])->each(function (Task $task) {
                Task::factory()->count(random_int(1, 2))->create([
                    'parent_id' => $task->id
                ]);
            });
        });
    }

    private function sprints(): void
    {
        Sprint::factory()->count(5)->create()->each(function (Sprint $sprint) {
            $tasks = Task::factory()->count(10)->create();
            $sprint->tasks()->saveMany($tasks);
        });
    }

    private function comments(): void
    {
        Task::factory()->count(5)->create()->each(function (Task $task) {
            $comment = Comment::factory()->count(10)->create();
            $task->commentAttachment()->attach($comment);
        });

        Sprint::factory()->count(5)->create()->each(function (Sprint $sprint) {
            $comment = Comment::factory()->count(10)->create();
            $sprint->commentAttachment()->attach($comment);
        });

        Event::factory()->count(5)->create()->each(function (Event $event) {
            $comment = Comment::factory()->count(10)->create();
            $event->commentAttachment()->attach($comment);
        });
    }

    private function events(): void
    {
        Task::factory()->count(5)->create()->each(function (Task $task) {
            $event = Event::factory()->count(8)->create()->each(function (Event $event) {
                $users = User::factory()->count(5)->create();
                $event->users()->attach($users);
            });
            $task->events()->attach($event);
        });

        Sprint::factory()->count(5)->create()->each(function (Sprint $sprint) {
            $event = Event::factory()->count(8)->create()->each(function (Event $event) {
                $users = User::factory()->count(5)->create();
                $event->users()->attach($users);
            });
            $sprint->events()->attach($event);
        });
    }
}
