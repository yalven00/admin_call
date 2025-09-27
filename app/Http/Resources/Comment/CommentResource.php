<?php

namespace App\Http\Resources\Comment;

use App\Http\Resources\User\UserShortlyResource;
use App\Models\Comment\Comment;
use Illuminate\Http\Resources\Json\JsonResource;

/**
 * @mixin Comment
 */
class CommentResource extends JsonResource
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
            'text_comment' => $this->text_comment,
            'parent_id' => $this->parent_id,
            'created_at' => $this->getCreatedAt(),
            'is_favorite' => !random_int(0, 1),
            'is_author' => $request->user()->id === $this->user_id,
            'user' => UserShortlyResource::make($this->user)->toArray($request),
        ];
    }

}
