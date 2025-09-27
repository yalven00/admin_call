<?php

return [

    /*
    |--------------------------------------------------------------------------
    | Third Party Services
    |--------------------------------------------------------------------------
    |
    | This file is for storing the credentials for third party services such
    | as Mailgun, Postmark, AWS and more. This file provides the de facto
    | location for this type of information, allowing packages to have
    | a conventional file to locate the various service credentials.
    |
    */

    'mailgun' => [
        'domain' => env('MAILGUN_DOMAIN'),
        'secret' => env('MAILGUN_SECRET'),
        'endpoint' => env('MAILGUN_ENDPOINT', 'api.mailgun.net'),
    ],

    'postmark' => [
        'token' => env('POSTMARK_TOKEN'),
    ],

    'ses' => [
        'key' => env('AWS_ACCESS_KEY_ID'),
        'secret' => env('AWS_SECRET_ACCESS_KEY'),
        'region' => env('AWS_DEFAULT_REGION', 'us-east-1'),
    ],


    'firebase' => [ 

    'api_key' => 'AIzaSyAeklqPT2YRPiOEOqV0bFIXu7P7_MpSgoc',
    'auth_domain' => 'my-project-1517997070738.firebaseapp.com',
    'database_url' => 'my-project-1517997070738.firebaseio.com',
    'project_id' => 'my-project-1517997070738',
    'storage_bucket' => 'crud-66568.appspot.com',
    'messaging_sender_id' => '6399947556078',
    'app_id' => '1:6399947556078:web:6a97ecddf7s4dsw5e10f',
    'measurement_id' => 'G-892WNWRCBP',
],

];
