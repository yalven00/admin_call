<?php

namespace App\Services\Matrix;

use App\Models\User;
use Illuminate\Support\Facades\Auth;

class UsersWhoSharePrivateRoomsService extends MatrixService
{
    public function query()
    {
        $userId = Auth::user()->id;
        $user = User::query()->find($userId);
        return $this->model->query()->where('user_id', $user->matrix_user)->orWhere('other_user_id', $user->matrix_user);
    }
}
