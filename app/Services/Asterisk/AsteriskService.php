<?php

namespace App\Services\Asterisk;

use App\Models\User;
use App\Models\Asterisk\PsAors;
use App\Models\Asterisk\PsAuths;
use App\Models\Asterisk\PsEndpoints;
use App\Models\Calls\CallSipUser;

class AsteriskService
{
    protected $model;

    public function __construct()
    {
        $modelName = strstr(array_slice(explode('\\', get_class($this)), -1)[0], 'Service', true);
        $model = "App\\Models\\Asterisk\\${modelName}";
        $this->model = new $model;
    }

    public function query()
    {
        return $this->model->query();
    }

    public static function saveById($model, $data = [], $key = 'id')
    {
        if (is_object($model)) {
            $model = get_class($model);
        }
        if ($item = $model::query()->find($data[$key])) {
            unset($data[$key]);
            $item->update();
        } else {
            $item = $model::create($data);
        }
        return $item;
    }

    public static function saveUserNumber(User $user)
    {
        $number = $user->id + 1000;

        static::saveById(new PsAors, [
            'id' => $number,
            'max_contacts' => 1,
            'remove_existing' => 'yes',
        ]);

        static::saveById(new PsAuths, [
            'id' => "${number}-auth",
            'username' => $number,
            'password' => getenv('ASTERISK_USER_PASSWORD'),
        ]);

        static::saveById(new PsEndpoints, [
            'id' => $number,
            'aors' => $number,
            'auth' => "${number}-auth",
            'context' => 'in',
            'disallow' => 'all',
            'allow' => 'ulaw,vp8,h264',
            'webrtc' => 'yes',
            'dtls_auto_generate_cert' => 'yes',
            'use_avpf' => 'yes',
            'rtcp_mux' => 'yes',
            'max_audio_streams' => 100,
            'max_video_streams' => 100,
            'direct_media' => 'no',
            'transport' => 'transport-wss',
            'use_avpf' => 'yes',
        ]);

        $callSipUser = static::saveById(new CallSipUser, [
            'user_id' => $user->id,
            'number' => $number, //bin2hex(random_bytes(10)),
            'password' => getenv('ASTERISK_USER_PASSWORD'), //sha1(uniqid('', true)), //s8nbrg43
        ], 'user_id');

        return $callSipUser;
    }
}
