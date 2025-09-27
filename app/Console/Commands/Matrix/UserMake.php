<?php
/**
 * php artisan matrix-user:make tkuhn@example.com
 * php artisan matrix-user:make --all=1
 * php artisan matrix-user:make test@mail.ru --password=12345
 */

namespace App\Console\Commands\Matrix;

use App\Models\User;
use App\Services\MatrixService;
use Illuminate\Console\Command;

/**
 * Class UserMake
 * @package App\Console\Commands
 */
class UserMake extends Command
{
    /**
     * The name and signature of the console command.
     *
     * @var string
     */
    protected $signature = 'matrix-user:make {email?} {--password=} {--all=}';

    /**
     * The console command description.
     *
     * @var string
     */
    protected $description = 'Add user in matrix by email';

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
        $email = $this->argument('email');

        if (!empty($email)) {
            return $this->byEmail($email);
        }

        $isAll = $this->option('all');

        if ((int)$isAll === 1) {
            return $this->all();
        }
    }

    private function byEmail($email): bool
    {
        $user = User::where('email', $email)->first();

        if (empty($user)) {
            $this->error("The user {$email} no exists.");
            return false;
        }

        $password = $this->option('password') ?? 'va3Lob2@';

        (new MatrixService())->checkAuth($email, $password);

        $this->info("The user {$email} created successfully in matrix. Password: {$password}");

        return true;
    }

    private function all(): bool
    {
        $users = User::query()->whereNull('matrix_user')->get();

        if (empty($users)) {
            $this->error("The users no exists.");
            return false;
        }

        $password = $this->option('password') ?? 'va3Lob2@';

        foreach ($users as $user) {
            (new MatrixService())->checkAuth($user->email, $password);
            sleep(1);
        }

        $this->info("The users created successfully in matrix. Password: {$password}");

        return true;
    }
}
