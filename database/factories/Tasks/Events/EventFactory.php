<?php

namespace Database\Factories\Tasks\Events;

use App\Models\Tasks\Events\Event;
use App\Models\Tasks\Sprints\Sprint;
use DateTime;
use DateTimeInterface;
use Illuminate\Database\Eloquent\Factories\Factory;

class EventFactory extends Factory
{
    /**
     * Define the model's default state.
     *
     * @return array
     */
    public function definition()
    {
        $timeStart = now();

        return [
            'title' => $this->faker->word(),
            'description' => $this->faker->realText(),
            'location' => $this->faker->city,
            'user_id' => 1,
            'start_at' => $timeStart->format(DateTime::ATOM),
            'time_start' => $timeStart->format("H:i"),
            'time_end' => (clone $timeStart)->addHours(2)->format("H:i"),
            'type' => $this->faker->randomElement(array_keys(Event::TYPES)),
            'is_all_day' => $this->faker->randomElement([
                Event::IS_ALL_DAY_TRUE,
                Event::IS_ALL_DAY_FALSE
            ]),
            'is_invite_others' => $this->faker->randomElement([
                Event::IS_INVITE_OTHER_TRUE,
                Event::IS_INVITE_OTHER_FALSE
            ]),
            'reply_type' => $this->faker->randomElement(Event::REPLY_TYPES),
            'notification_type' => $this->faker->randomElement(Event::NOTIFICATION_TYPES),
            'is_mon' => $this->faker->numberBetween(0, 1),
            'is_tue' => $this->faker->numberBetween(0, 1),
            'is_wed' => $this->faker->numberBetween(0, 1),
            'is_thur' => $this->faker->numberBetween(0, 1),
            'is_fri' => $this->faker->numberBetween(0, 1),
            'is_sat' => $this->faker->numberBetween(0, 1),
            'is_sun' => $this->faker->numberBetween(0, 1),
        ];
    }
}
