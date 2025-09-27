<?php

namespace App\Models\Asterisk;

class PsEndpoints extends Asterisk
{
    protected $fillable = [
        'id',
        'aors',
        'auth',
        'context',
        'disallow',
        'allow',
        'webrtc',
        'dtls_auto_generate_cert',
        'use_avpf',
        'rtcp_mux',
        'max_audio_streams',
        'max_video_streams',
        'direct_media',
        'transport',
        'use_avpf',
    ];
}
