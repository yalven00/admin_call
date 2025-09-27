<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\User;
use App\Services\PermissionsService;
use Spatie\Permission\Models\Permission;

class PermissionsController extends Controller
{
   public function list()
   {
       return Permission::query()->get()->map(function($item) {
           return [
               'id' => $item->id,
               'text' => $item->name
           ];
       });
    }

    /**
     * Display a listing of permissions from current logged user.
     *
     * @return \Illuminate\Http\JsonResponse
     */
    public function __invoke()
    {
        return auth()->user()->getAllPermissions()->pluck('name');
    }

    public function refreshPermissions(PermissionsService $permissionsService)
    {
        $permissions = $permissionsService->checkUserPermissions();
        $admin = User::query()->where(['name' => 'admin'])->first();
        if ($permissions && $admin) {
            $admin->syncPermissions($permissions);
        }
    }
}
