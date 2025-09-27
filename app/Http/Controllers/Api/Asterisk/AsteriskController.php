<?php

namespace App\Http\Controllers\Api\Asterisk;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;

class AsteriskController extends Controller
{
    protected $model;
    protected $service;

    public function __construct()
    {
        $modelName = strstr(array_slice(explode('\\', get_class($this)), -1)[0], 'Controller', true);
        $serviceName = "\\App\\Services\\Asterisk\\${modelName}Service";
        $modelName = "\\App\\Models\\Asterisk\\${modelName}";
        $this->model = new $modelName;
        $this->service = new $serviceName;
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
