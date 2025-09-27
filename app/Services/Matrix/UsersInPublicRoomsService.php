<?php

namespace App\Services\Matrix;

use App\Models\User;
use Illuminate\Support\Facades\Auth;

class UsersInPublicRoomsService extends MatrixService
{
    public function query()
    {
        $userId = Auth::user()->id;
        $user = User::query()->find($userId);
        return $this->model->query()->where('user_id', $user->matrix_user);
    }
}
