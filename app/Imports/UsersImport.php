<?php

namespace App\Imports;

use App\Models\User;
use Illuminate\Support\Facades\Hash;
use Maatwebsite\Excel\Concerns\ToModel;
use Maatwebsite\Excel\Concerns\WithUpserts;
use Maatwebsite\Excel\Concerns\WithHeadingRow;

class UsersImport implements ToModel, WithUpserts, WithHeadingRow
{
    /**
     * @param array $row
     *
     * @return User|null
     */
    public function model(array $row)
    {
        return new User([
            'name'     => implode(' ', [$row['last_name'], $row['first_name'], $row['second_name']]),
            'last_name'    => $row['last_name'],
            'first_name'    => $row['first_name'],
            'second_name'    => $row['second_name'],
            'email'    => $row['email'],
            'password' => Hash::make($row['password']),
            'number'    => $row['number'],
            'position'    => $row['position'],
            'department'    => $row['department'],
            'snils'    => $row['snils'],
        ]);
    }

    /**
     * @return string|array
     */
    public function uniqueBy()
    {
        return 'email';
    }

    public function headingRow(): int
    {
        return 1;
    }
}
