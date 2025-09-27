<?php

namespace App\Services\Matrix;

class MatrixService
{
    protected $model;

    public function __construct()
    {
        $modelName = strstr(array_slice(explode('\\', get_class($this)), -1)[0], 'Service', true);
        $model = "App\\Models\\Matrix\\${modelName}";
        $this->model = new $model;
    }

    public function query()
    {
        return $this->model->query();
    }
}
