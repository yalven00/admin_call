<!doctype html>
<html lang="{{ str_replace('_', '-', app()->getLocale()) }}">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">

    <!-- CSRF Token -->
    <meta name="csrf-token" content="{{ csrf_token() }}">

    <!-- Scripts -->
{{--    <script src="{{ asset('js/olm/olm.js') }}" defer></script>--}}
    <script src="{{ asset('js/app.js') }}" defer></script>
{{--    <script src="{{ asset('js/script.js') }}" defer></script>--}}
{{--    <script src="{{ asset('js/lightbox-plus-jquery.js') }}" defer></script>--}}
    <script src="{{ asset('js/jquery-3.6.1.min.js') }}" defer></script>
    <script src="{{ asset('js/jquery.fancybox.js') }}" defer></script>

    <!-- Fonts -->
    <link rel="dns-prefetch" href="//fonts.gstatic.com">

    <meta http-equiv="X-UA-Compatible" content="ie=edge">

    <!-- Styles -->
{{--    <link href="{{ asset('css/lightbox.css') }}" rel="stylesheet">--}}
    <link href="{{ asset('css/jquery.fancybox.css') }}" rel="stylesheet">
    <link href="{{ asset('css/style.css') }}" rel="stylesheet">
    <link href="{{ asset('css/app.css') }}" rel="stylesheet">

    <title>{{ config('app.name', 'Laravel') }}</title>
</head>
<body>
    <app id="app"></app>
</body>

</html>
