<?php

namespace App\Http\Resources\Todo;

use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

class Todo extends JsonResource
{
    /**
     * Transform the resource into an array.
     *
     * @param  Request  $request
     * @return array
     */
    public function toArray($request)
    {
        if (is_null($this->resource)) {
            return [];
        }

        return [
            'id' => $this->id,
            'user_id' => $this->user_id,
            'status' => $this->status,
            'title' => $this->title,
            'tag' => $this->tag,
            'slug' => $this->slug,
            'description' => $this->description,
            'start_period' => $this->start_period,
            'end_period' => $this->end_period,
            'created_at' => $this->created_at,
            'updated_at' => $this->updated_at,
            'deleted_at' => $this->deleted_at,
            'expired_at' => $this->expired_at,
            'is_expired' => $this->is_expired,
            'is_daily_reminder' => $this->is_daily_reminder,
            'is_weekly_reminder' => $this->is_weekly_reminder,
            'is_monthly_reminder' => $this->is_monthly_reminder,
        ];
    }
}
