<?php

namespace App\Providers;

use App\Models\Calls\Call;
use App\Models\Tasks\Sprints\Sprint;
use App\Models\Tasks\Task;
use App\Models\Tasks\Events\Event;
use App\Policies\CallPolicy;
use App\Policies\Tasks\EventPolicy;
use App\Policies\Tasks\SprintPolicy;
use App\Policies\Tasks\TaskPolicy;
use Illuminate\Foundation\Support\Providers\AuthServiceProvider as ServiceProvider;

class AuthServiceProvider extends ServiceProvider
{
    /**
     * The policy mappings for the application.
     *
     * @var array<class-string, class-string>
     */
    protected $policies = [
        Task::class => TaskPolicy::class,
        Sprint::class => SprintPolicy::class,
        Call::class => CallPolicy::class,
        Event::class => EventPolicy::class
    ];

    /**
     * Register any authentication / authorization services.
     *
     * @return void
     */
    public function boot()
    {
        $this->registerPolicies();

        //
    }
}
