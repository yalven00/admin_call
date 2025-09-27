<?php

namespace App\Services;
use App\Models\Notification;
use Illuminate\Support\Facades\Auth;

class NotificationService
{
    protected $model;

    public function __construct()
    {
        $this->model = new Notification;
    }

    public function query()
    {
        return $this->model->query()->where('user_id', Auth::user()->id);
    }
}
