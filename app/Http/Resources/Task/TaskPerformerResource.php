<?php

namespace App\Http\Resources\Task;

use App\Http\Resources\User\UserShortlyResource;
use App\Models\Tasks\Performer;
use Illuminate\Http\Resources\Json\JsonResource;

/**
 * @mixin Performer
 */
class TaskPerformerResource extends JsonResource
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
        $userInfo = UserShortlyResource::make($this->user)->toArray($request);

        return [
            'role_code' => $this->role,
            'role_name' => Performer::getRoleNameByCode($this->role),
        ] + $userInfo;
    }

}
