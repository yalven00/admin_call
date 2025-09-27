<?php

namespace App\Policies\Tasks;

use App\Models\Tasks\Sprints\Sprint;
use App\Models\User;
use Illuminate\Auth\Access\HandlesAuthorization;
use Illuminate\Auth\Access\Response;

class SprintPolicy
{
    use HandlesAuthorization;

    /**
     * Determine whether the user can view any models.
     *
     * @param  Sprint $sprint
     * @return Response|bool
     */
    public function viewAny(Sprint $sprint)
    {
        //
    }

    /**
     * Determine whether the user can view the model.
     *
     * @param  User  $user
     * @param  Sprint $sprint
     * @return Response|bool
     */
    public function show(User $user, Sprint $sprint)
    {
        return true; // todo добавить логику показа спринта, когда она появится
    }

    /**
     * Determine whether the user can create models.
     *
     * @param  User  $user
     * @return Response|bool
     */
    public function create(User $user)
    {
        //
    }

    /**
     * Determine whether the user can update the model.
     *
     * @param  User  $user
     * @param  Sprint $sprint
     * @return Response|bool
     */
    public function update(User $user, Sprint $sprint)
    {
        return $sprint->user_id === $user->id;
    }

    /**
     * Determine whether the user can delete the model.
     *
     * @param  User  $user
     * @param  Sprint $sprint
     * @return Response|bool
     */
    public function destroy(User $user, Sprint $sprint)
    {
        return $sprint->user_id === $user->id;
    }

    public function finish(User $user, Sprint $sprint)
    {

    }
}
