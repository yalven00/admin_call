<?php

namespace App\Services\Calls\Sip;

use App\Models\User;

class SipService
{
    const MAX_MATRIX_IDS= 20;

    public function searchSipByMatrixIds(array $matrixIds)
    {
        if (empty($matrixIds)) {
            return [];
        }

        return User::query()
            ->whereHas('sip', function ($query) {
                return $query->whereNotNull('user_id');
            })
            ->whereIn('users.matrix_user', $matrixIds)
            ->orderByDesc('users.id')
            ->limit(self::MAX_MATRIX_IDS)
            ->get();
    }

}
