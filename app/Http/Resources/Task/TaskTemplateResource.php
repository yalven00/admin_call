<?php

namespace App\Http\Resources\Task;

use App\Models\Tasks\Template;
use Illuminate\Http\Resources\Json\JsonResource;

/**
 * @mixin Template
 */
class TaskTemplateResource extends JsonResource
{

    public static $wrap = null;

    /**
     * Transform the resource into an array.
     *
     * @param \Illuminate\Http\Request $request
     * @return array|\Illuminate\Contracts\Support\Arrayable|\JsonSerializable
     */
//    public function toArray($request)
//    {
//        return [
//            'id' => $this->id,
//            'title' => $this->title,
//            'description' => (string)$this->description,
//            'status' => $this->status,
//        ];
//    }

}
