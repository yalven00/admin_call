<?php

namespace App\Http\Resources\User;

use App\Models\User;
use Illuminate\Http\Resources\Json\JsonResource;

/**
 * Сжатый ресурс для пользователя
 * @mixin User
 *
 * @OA\Schema(
 *     schema="UserShortlyResource",
 *     title="Пользователь - короткая запись",
 *     @OA\Property(
 *          description="Id - пользователя",
 *          property="id",
 *          type="int",
 *          example="1"
 *     ),
 *     @OA\Property(
 *          description="Полное имя (ФИО)",
 *          property="name",
 *          type="string",
 *          example="Петров Петр Петрович"
 *     ),
 *     @OA\Property(
 *          description="Имя-Фамилия",
 *          property="name_surname",
 *          type="string",
 *          example="Петров Петр"
 *     ),
 *     @OA\Property(
 *          description="Аватар (относительная ссылка)",
 *          property="avatar",
 *          type="string",
 *          example=""
 *     ),
 * )
 */
class UserShortlyResource extends JsonResource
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
        $data = [
            'id' => $this->id,
            'name' => $this->name,
            'name_surname' => $this->getNameSurname(),
            'avatar' => '',
        ];

        return $data;
    }

}
