<?php

// php ws.php start -d
// php ws.php stop
// https://github.com/walkor/workerman#available-commands

/*
var socket = new WebSocket("wss://dls-dev1.shvetsov.tech:6002/ws");
socket.onmessage = (message) => console.log(message.data);
socket.send(JSON.stringify({action: 'join', user_id: 1, room_id: 3000}));
*/

use Workerman\Worker;

require_once __DIR__ . '/vendor/autoload.php';

$dotenv = Dotenv\Dotenv::createUnsafeImmutable(__DIR__);
$dotenv->load();

// SSL context.
$context = [
    'ssl' => [
        'local_cert'  => getenv('WEBSOCKETS_SSL_LOCAL_CERT'),
        'local_pk'    => getenv('WEBSOCKETS_SSL_LOCAL_PK'),
        'verify_peer' => false,
    ]
];

// Create a Websocket server with ssl context.
$ws_worker = new Worker('websocket://0.0.0.0:' . getenv('WEBSOCKETS_PORT'), $context);

// Enable SSL. WebSocket+SSL means that Secure WebSocket (wss://). 
// The similar approaches for Https etc.
$ws_worker->transport = 'ssl';

// Emitted when new connection come
$ws_worker->onConnect = function ($connection) {
    //echo "New $connection->id connection\n";
};

$ws_worker->rooms = [];

// Emitted when data received
$ws_worker->onMessage = function ($connection, $data) use ($ws_worker) {
    // Send hello $data
    //echo "Message from $connection->id: $data\n";
    try {
        $request = (array) json_decode($data, true);
    } catch (\Exception $e) {
        $request = [];
    }
    if (empty($request['action']) || empty($request['user_id']) || empty($request['room_id'])) {
        return;
    }
    $connection->room_id = $request['room_id'];
    switch ($request['action']) {
        case 'join':
            $ws_worker->rooms[$connection->room_id][$connection->id] = $request['user_id'];
        break;
        case 'show':
        break;
    }
    foreach($ws_worker->connections as $conn)
    {
        if ($conn->room_id == $connection->room_id) {
            $conn->send(json_encode(array_values($ws_worker->rooms[$connection->room_id])));
        }
    }
};

// Emitted when connection closed
$ws_worker->onClose = function ($connection) use ($ws_worker) {
    //echo "Connection $connection->id closed\n";
    if (isset($connection->room_id)) {
        unset($ws_worker->rooms[$connection->room_id][$connection->id]);
        foreach($ws_worker->connections as $conn)
        {
            $conn->send(json_encode(array_values($ws_worker->rooms[$connection->room_id])));
        }
    }
};

// Run worker
Worker::runAll();
