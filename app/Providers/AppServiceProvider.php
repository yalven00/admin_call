<?php

namespace App\Providers;

use Illuminate\Support\ServiceProvider;
use App\Repositories\TodoRepository;
use App\Repositories\TodoRepositoryInterface;

class AppServiceProvider extends ServiceProvider
{
    /**
     * Register any application services.
     *
     * @return void
     */
    public function register()
    {
        /*if (isProduction()) {
            $this->app['request']->server->set('HTTPS', true);
        }*/
        if (env('APP_ENV') !== 'local' && env('REQ_SCHEME') == 'https' || parse_url(env('APP_URL'), PHP_URL_SCHEME) == 'https') {
            $this->app['request']->server->set('HTTPS', true);
        }

        $this->app->register(\L5Swagger\L5SwaggerServiceProvider::class);

        if (!isProduction()) {
            $this->app->register(\Laravel\Telescope\TelescopeServiceProvider::class);
            $this->app->register(TelescopeServiceProvider::class);
        }

        $this->app->bind('App\Repositories\TodoRepositoryInterface');

    }

    /**
     * Bootstrap any application services.
     *
     * @return void
     */
    public function boot()
    {
        //
    }
}
