<?php

namespace App\Http\Resources\Task;

use App\Http\Resources\User\UserShortlyResource;
use App\Models\Tasks\History;
use Illuminate\Http\Resources\Json\JsonResource;

/**
 * @mixin History
 */
class TaskHistoryResource extends JsonResource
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
            'created_at' => $this->created_at,
            'details' => $this->history_data['details'] ?? [],
            'user' => UserShortlyResource::make($this->user)->toArray($request),
        ];
    }

}
