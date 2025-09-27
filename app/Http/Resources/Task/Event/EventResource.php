<?php

namespace App\Http\Resources\Task\Event;

use App\Http\Resources\File\FileResource;
use App\Http\Resources\Task\Sprint\SprintShortlyResource;
use App\Http\Resources\Task\TaskShortlyResource;
use App\Http\Resources\User\UserShortlyResource;
use App\Models\Tasks\Events\Event;
use Illuminate\Http\Resources\Json\JsonResource;

/**
 * @mixin Event
 */
class EventResource extends JsonResource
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
            'type' => $this->type,
            'location' => $this->location,
            'start_at' => $this->start_at->format('Y-m-d'),
            'time_start' => $this->time_start->format('H:i'),
            'time_end' => $this->time_end->format('H:i'),
            'is_all_day' => $this->is_all_day,
            'is_invite_others' => $this->is_invite_others,
            'notification_type' => $this->notification_type,
            'reply_type' => $this->reply_type,
            'is_mon' => $this->is_mon,
            'is_tue' => $this->is_tue,
            'is_wed' => $this->is_wed,
            'is_thur' => $this->is_thur,
            'is_fri' => $this->is_fri,
            'is_sat' => $this->is_sat,
            'is_sun' => $this->is_sun,
            'user' => UserShortlyResource::make($this->user),
            'files' => FileResource::collection($this->fileAttachment),
            'members' => UserShortlyResource::collection($this->users),
            'task' => TaskShortlyResource::make($this->task),
            'sprint' => SprintShortlyResource::make($this->sprint),
        ];
    }
}
