<?php

namespace Database\Factories\Tasks\Tags;

use Illuminate\Database\Eloquent\Factories\Factory;

class TagFactory extends Factory
{
    /**
     * Define the model's default state.
     *
     * @return array
     */
    public function definition()
    {
        return [
            'title' => $this->faker->word(),
            'description' => $this->faker->realText(),
            'status' => 1,
            'user_id' => 1
        ];
    }
}
