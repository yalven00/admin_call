<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Notification;
use App\Services\NotificationService;

class NotificationsController extends Controller
{
    protected $model;
    protected $service;

    public function __construct()
    {
        $this->model = new Notification;
        $this->service = new NotificationService;
    }

    public function index(Request $request)
    {
        return $this->service->query()->get();
    }

    public function store(Request $request)
    {
        return $this->service->query()->create($request->only($this->model->getFillable()));
    }

    public function show($id)
    {
        return $this->service->query()->findOrFail($id);
    }

    public function update(Request $request, $id)
    {
        $item = $this->service->query()->findOrFail($id);
        $item->update($request->only($this->model->getFillable()));
        return $item;
    }

    public function destroy($id)
    {
        $item = $this->service->query()->findOrFail($id);
        $item->delete();
    }
}
