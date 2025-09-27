<?php

namespace Database\Seeders;

use App\Models\User;
use App\Services\PermissionsService;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;
use Illuminate\Contracts\Auth\UserProvider;

class AdminUserSeeder extends Seeder
{
    /**
     * Run the database seeds.
     *
     * @return void
     */
    public function run(PermissionsService $permissionsService)
    {
        $admin = User::updateOrCreate(['name' => 'admin'], [
            'name' => 'admin',
            'email' => 'admin@test.ts',
            'password' => Hash::make('gfhjkm2022'),
        ]);
        $admin->syncPermissions($permissionsService->checkUserPermissions());
    }
}
