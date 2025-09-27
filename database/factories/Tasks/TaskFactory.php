<?php

namespace Database\Factories\Tasks;

use App\Models\Tasks\Task;
use Illuminate\Database\Eloquent\Factories\Factory;

class TaskFactory extends Factory
{
    /**
     * Define the model's default state.
     *
     * @return array
     */
    public function definition()
    {
        return [
            'user_id' => 1,
            'title' => $this->faker->text(),
            'description' => $this->faker->realText(),
            'status' => $this->faker->randomElement(array_keys(Task::STATUSES)),
            'type' => $this->faker->randomElement(Task::TYPES),
            'priority' => $this->faker->randomElement(array_keys(Task::PRIORITIES)),
            'duration' => $this->faker->numberBetween(1,20),
            'story_points' => $this->faker->numberBetween(1,20),
        ];
    }
}
