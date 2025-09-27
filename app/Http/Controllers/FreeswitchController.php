<?php

namespace App\Http\Controllers;

use App\Models\User;

class FreeswitchController extends Controller
{
    public function catalog()
    {
        /**
         * @var \Illuminate\Database\Eloquent\Builder $query
         */

        $query = User::query()
            ->notBlocked()
            ->whereHas('sip', function ($query) {
                return $query->whereNotNull('user_id');
            });

        return response()->view('freeswitch/catalog', [
            'users' => $query->get()
        ])->header('Content-type', 'text/xml');
    }
}
