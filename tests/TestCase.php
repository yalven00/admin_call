<?php

namespace Tests;

use App\Models\User;
use Carbon\Carbon;
use Illuminate\Foundation\Testing\DatabaseMigrations;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Foundation\Testing\TestCase as BaseTestCase;
use Illuminate\Foundation\Testing\WithFaker;

/**
 * Class TestCase
 * @package Tests
 */
abstract class TestCase extends BaseTestCase
{
    use CreatesApplication;
    use WithFaker;
//    use DatabaseMigrations;
//    use RefreshDatabase;

    protected User $user;

    protected function setUp(): void
    {
        parent::setUp();
//        $this->artisan('permission:init');

        $this->user = $this->user();
        $this->actingAs($this->user);
        Carbon::setTestNow();
    }

    /**
     * @param array $data
     * @return \Illuminate\Database\Eloquent\Collection|\Illuminate\Database\Eloquent\Model|User
     */
    protected function user(array $data = [])
    {
        return User::factory()->create($data);
    }

    /**
     * @return int
     */
    protected function randInt(): int
    {
        return $this->faker->numberBetween(50000);
    }
}
