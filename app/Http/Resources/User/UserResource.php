<?php

namespace App\Http\Resources\User;

use App\Models\User;
use Illuminate\Http\Resources\Json\JsonResource;
use Illuminate\Support\Facades\Auth;

/**
 * @mixin User
 */
class UserResource extends JsonResource
{

    public static $wrap = null;

    /**
     * Transform the resource into an array.
     *
     * @param \Illuminate\Http\Request $request
     * @return array|\Illuminate\Contracts\Support\Arrayable|\JsonSerializable
     */
    public function toArray($request)
    {
        $contacts = $this->contacts->toArray();
        $data = [
            'id' => $this->id,
            'name' => $this->name,
            'name_surname' => $this->getNameSurname(),
            'first_name' => $this->first_name,
            'second_name' => $this->second_name,
            'last_name' => $this->last_name,
            'email' => $this->email,
            'number' => $this->number,
            'department' => $this->department,
            'position' => $this->position,
            'snils' => $this->snils,
            'created_at' => $this->created_at,
//            'updated_at' => $this->updated_at,
//            'deleted_at' => $this->deleted_at,
            'blocked' => (bool)$this->blocked,
            'matrix_device' => $this->matrix_device,
            'matrix_token' => $this->matrix_token, //todo проверить нужно ли отдавать это в списках
            'matrix_user' => $this->matrix_user,
            'matrix_password' => $this->matrix_password,
            'file' => $this->file,
            'sip' => [
                'number' => $this->getSipNumber(),
                'password' => $this->sip ? $this->sip->password : null, //todo это точно не надо отдавать в списках
            ],
            'emails' => array_filter($contacts, function($c) { return $c['type'] == 1; }),
            'phones' => array_filter($contacts, function($c) { return $c['type'] == 2; }),
        ];

        /*if (Auth::user()->id != $this->id) {
            unset($data['matrix_password']);
        }*/

        return $data;
    }

}
