<?php

namespace App\Http\Resources\Task;

use App\Models\Tasks\Performer;
use App\Models\Tasks\Task;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

/**
 * @mixin Task
 */
class TaskShortlyResource extends JsonResource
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
        $role = $this->getRole($request);

        return [
            'id' => $this->id,
            'title' => $this->title,
            'description' => $this->description,
            'created_at' => $this->created_at,
            'deleted_at' => $this->deleted_at,
            'expired_at' => $this->expired_at ? $this->expired_at->format('Y-m-d') : '',
            'start_at' => $this->start_at ? $this->start_at->format('Y-m-d') : '',
            'status' => $this->status,
            'duration' => $this->duration,
            'story_points' => $this->story_points,
            'status_name' => $this->getStatusName(),
            'type' => $this->type,
            'priority' => $this->priority,
            'priority_name' => $this->getPriorityName(),
            'slug' => $this->slug,
            'role' => $role,
            'parent_id' => $this->parent_id,
            'template_id' => $this->template_id,
            'permissions' => $this->getPermissionsByRole($request, $role),
            'is_expired' => $this->expired_at && now()->lessThan($this->expired_at),
        ];
    }

    /**
     * @param \Illuminate\Http\Request $request
     * @return array
     */
    private function getRole(Request $request): array
    {
        $isAuthor = $this->user_id === $request->user()->id;

        if ($isAuthor) {
            return [
                'id' => Performer::ROLE_AUTHOR,
                'name' => Performer::ROLES[Performer::ROLE_AUTHOR],
            ];
        }

        $roles = $this->getRolesByUserId($request->user()->id);

        if (empty($roles)) {
            return [
                'id' => Performer::ROLE_ONLY_VIEW,
                'name' => Performer::ROLES[Performer::ROLE_ONLY_VIEW],
            ];
        }

        return [
            'id' => $roles[0],
            'name' => Performer::ROLES[$roles[0]] ?? '-',
        ];
    }

    /**
     * @return bool[]
     */
    private function getPermissionsByRole(Request $request): array
    {
        $userId = $request->user()->id;

        return [
            'is_edit_task' => $this->isEditTask($userId),
            'is_change_status' => $this->isChangeStatus($userId),
            'is_change_priority' => $this->isChangePriority($userId),
            'is_change_expired_at' => $this->isChangeExpiredAt($userId)
        ];
    }
}
