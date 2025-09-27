<?php

namespace App\Policies\Tasks;

use App\Models\Tasks\Task;
use App\Models\User;
use Illuminate\Auth\Access\HandlesAuthorization;
use Illuminate\Auth\Access\Response;

class TaskPolicy
{
    use HandlesAuthorization;

    /**
     * Determine whether the user can view any models.
     *
     * @param Task $task
     * @return Response|bool
     */
    public function viewAny(Task $task)
    {
        return true;
    }

    /**
     * Determine whether the user can view the model.
     *
     * @param User $user
     * @param Task $task
     * @return Response|bool
     */
    public function show(User $user, Task $task)
    {
        return true; // todo добавить логику показа задачи, когда она появится
    }

    /**
     * Determine whether the user can create models.
     *
     * @param User $user
     * @return Response|bool
     */
    public function create(User $user)
    {
        return true;
    }

    /**
     * Determine whether the user can update the model.
     *
     * @param User $user
     * @param Task $task
     * @return Response|bool
     */
    public function update(User $user, Task $task)
    {
        return $task->isEditTask($user->id) ||
            $task->isChangeStatus($user->id) ||
            $task->isChangePriority($user->id) ||
            $task->isChangeExpiredAt($user->id);
    }

    /**
     * Determine whether the user can delete the model.
     *
     * @param User $user
     * @param Task $task
     * @return Response|bool
     */
    public function destroy(User $user, Task $task)
    {
        return $task->isEditTask($user->id);
    }
}
