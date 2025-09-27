<?php

namespace App\Http\Resources\Call;

use App\Models\Calls\Call;
use Illuminate\Http\Resources\Json\JsonResource;

/**
 * @mixin Call
 */
class CallResource extends JsonResource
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
        return [
            'id' => $this->id,
            'title' => $this->title,
            'description' => $this->description,
            'created_at' => $this->created_at,
//            'deleted_at' => $this->deleted_at,
            'status' => $this->status,
            'type' => $this->type,
            'error' => $this->error,
        ];
    }

}
