<?php

namespace App\Http\Controllers;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Services\NotificationService;

class SygnalController extends Controller
{
    public function notify(Request $request, NotificationService $service)
    {
        // if ($_SERVER['HTTP_USER_AGENT'] == 'Synapse/1.73.0') {}
        $notification = $request->input('notification');
        $service->query()->create([
            'type' => 'chat',
            'action_type' => 'incoming_message',
            'action_type_description' => $notification['sender_display_name'] + ' прислал сообщение',
            'action_for_object_id' => '',
            'is_readed' => false,
            'json' => $notification,
        ]);
        return ['rejected' => []];
    }
}
