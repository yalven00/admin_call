<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Http\Requests\User\ResourceIndexRequest;
use Illuminate\Http\Request;
use Spatie\Permission\Models\Permission;
use Spatie\Permission\Models\Role;

class RolesController extends Controller
{
    public function index(ResourceIndexRequest $request)
    {
        $query = Role::query()->with('permissions');
        foreach ($request->getSorts() as $column => $direction) {
            $query->orderBy($column, $direction);
        }
        return $query->paginate();
    }

    public function show($id)
    {
        return Role::query()
            ->findOrFail($id)
            ->toJson();
    }

    public function store(Request $request)
    {
        $role = Role::query()->create([
            'name' => $request->get('name'),
            'guard_name' => 'web',
        ]);
        $permissions = Permission::findMany(json_decode($request->get('permissions')));
        $role->syncPermissions($permissions);
        return $role->toJson();
    }

    public function update($id, Request $request)
    {
        $role = Role::query()->findOrFail($id);

        $attributes = [
            'name' => $request->get('name'),
        ];
        $role->update($attributes);
        $permissions = Permission::findMany(json_decode($request->get('permissions')));
        $role->syncPermissions($permissions);
        return $role->toJson();
    }

    public function destroy($id)
    {
        Role::query()->findOrFail($id)->delete();
    }

    public function list()
    {
        return Role::query()->get()->map(function($item) {
            return [
                'id' => $item->id,
                'text' => $item->name
            ];
        });
    }

    /**
     * Display a listing of roles from current logged user.
     *
     * @return \Illuminate\Http\JsonResponse
     */
    public function __invoke()
    {
        return auth()->user()->getRoleNames();
    }


}
