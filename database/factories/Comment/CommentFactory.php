<?php

namespace Database\Factories\Comment;

use Illuminate\Database\Eloquent\Factories\Factory;

class CommentFactory extends Factory
{
    /**
     * Define the model's default state.
     *
     * @return array
     */
    public function definition()
    {
        return [
            'text_comment' => $this->faker->realText(),
            'user_id' => 1
        ];
    }
}
