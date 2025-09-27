<?php
/**
 * php artisan users-sip:make
 */

namespace App\Console\Commands\Calls;

use App\Models\Calls\CallSipUser;
use App\Models\User;
use Illuminate\Console\Command;
use App\Services\Asterisk\AsteriskService;

/**
 * Class UserMakeSip
 * @package App\Console\Commands
 */
class UserMakeSip extends Command
{
    /**
     * The name and signature of the console command.
     *
     * @var string
     */
    protected $signature = 'users-sip:make';

    /**
     * The console command description.
     *
     * @var string
     */
    protected $description = 'Add user sip phone num';

    /**
     * Create a new command instance.
     *
     * @return void
     */
    public function __construct()
    {
        parent::__construct();
    }

    /**
     * Execute the console command.
     */
    public function handle()
    {
        /**
         * @var \Illuminate\Database\Eloquent\Builder $query
         */
        $query = User::query()
            ->notBlocked();

        $count = $query->count();

        $query->chunkById(50, function ($users) {
            foreach ($users as $user) {
                if (empty($user->number)) {
                    continue;
                }
                AsteriskService::saveUserNumber($user);
            }

        });

        $this->info("The users {$count} sip/pass for FreeSwitch created successfully");
    }
}
