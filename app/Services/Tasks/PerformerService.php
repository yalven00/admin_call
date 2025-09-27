<?php

namespace App\Services\Tasks;

use App\Models\User;
use Illuminate\Validation\Rule;

class PerformerService
{
    /**
     * @return array
     */
    public static function getMembersRules(): array
    {
        $members = [];
        $members['performers'] = ['array'];
        foreach (['executors', 'responsible', 'observers', 'authors'] as $keyName) {
            $members['members.' . $keyName] = ['array'];
            $members['members.' . $keyName . '.*'] = [
                'required',
                'integer',
                Rule::exists(User::class, 'id'),
            ];
        }

        return $members;
    }
}
