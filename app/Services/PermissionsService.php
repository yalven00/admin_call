<?php


namespace App\Services;


use Spatie\Permission\Models\Permission;

class PermissionsService
{
    public static $adminPermissions = [
        ['name' => 'settings.*'],
        ['name' => 'users.*'],
        ['name' => 'roles.*'],
        ['name' => 'pages.*'],
    ];

    public function checkUserPermissions()
    {
        $permissions = [];
        foreach(self::$adminPermissions as $item) {
            $attributes = array_merge(['guard_name' => 'api'], $item);
            $permissions[] = Permission::firstOrCreate($attributes, $attributes);
        }
        return $permissions;
    }
}
