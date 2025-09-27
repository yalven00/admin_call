<?php

namespace Database\Factories\Tasks\Sprints;

use App\Models\Tasks\Sprints\SprintPerformer;
use App\Models\User;
use Illuminate\Database\Eloquent\Factories\Factory;

class SprintPerformerFactory extends Factory
{
    /**
     * Define the model's default state.
     *
     * @return array
     */
    public function definition()
    {
        return [
            'sprint_id' => 1,
            'user_id' => User::factory(),
            'role' => $this->faker->randomElement(array_keys(SprintPerformer::ROLES)),
        ];
    }
}
