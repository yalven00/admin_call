<?php

namespace Database\Factories\Tasks\Sprints;

use App\Models\Tasks\Sprints\Sprint;
use Illuminate\Database\Eloquent\Factories\Factory;

class SprintFactory extends Factory
{
    /**
     * Define the model's default state.
     *
     * @return array
     */
    public function definition()
    {
        $startPeriod = now();

        return [
            'title' => $this->faker->word(),
            'description' => $this->faker->realText(),
            'start_at' => $startPeriod,
            'expired_at' => $startPeriod->clone()->addDays(3),
            'status' => $this->faker->randomElement(array_keys(Sprint::STATUSES)),
            'duration' => $this->faker->randomElement(array_keys(Sprint::DURATIONS)),
            'user_id' => 1
        ];
    }
}
