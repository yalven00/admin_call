<?php

namespace Database\Factories\Tasks;

use App\Models\Tasks\Performer;
use App\Models\User;
use Illuminate\Database\Eloquent\Factories\Factory;

class PerformerFactory extends Factory
{
    /**
     * Define the model's default state.
     *
     * @return array
     */
    public function definition()
    {
        return [
            'task_id' => 1,
            'user_id' => User::factory(),
            'role' => $this->faker->randomElement(array_keys(Performer::ROLES)),
        ];
    }
}
