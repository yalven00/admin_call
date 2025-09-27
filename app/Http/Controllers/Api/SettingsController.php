<?php

namespace App\Http\Controllers\Api;


use App\Http\Controllers\Controller;
use App\Models\Settings;
use Illuminate\Http\Request;

class SettingsController extends Controller
{
    public function index()
    {
        return Settings::all()->map(function ($item) {
            $item->type = Settings::getType($item->key);
            return $item;
        });
    }

    public function store(Request $request)
    {
        foreach (array_keys(Settings::$keys) as $key) {
            if ($request->has($key)) {
                Settings::setSetting($key, $request->get($key));
            }
        }
    }
}
