<?php

namespace App\Policies;

use App\Models\Calls\Call;
use App\Models\User;
use Illuminate\Auth\Access\HandlesAuthorization;
use Illuminate\Auth\Access\Response;

class CallPolicy
{
    use HandlesAuthorization;

    /**
     * Determine whether the user can view any models.
     *
     * @param  Call $call
     * @return Response|bool
     */
    public function viewAny(Call $call)
    {
        //
    }

    /**
     * Determine whether the user can view the model.
     *
     * @param  User  $user
     * @param  Call $call
     * @return Response|bool
     */
    public function show(User $user, Call $call)
    {
        return true; // todo добавить логику показа звонка, когда она появится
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
     * @param  Call $call
     * @return Response|bool
     */
    public function update(User $user, Call $call)
    {
        return $call->user_id === $user->id;
    }

    /**
     * Determine whether the user can delete the model.
     *
     * @param  User  $user
     * @param  Call $call
     * @return Response|bool
     */
    public function destroy(User $user, Call $call)
    {
        return $call->user_id === $user->id;
    }
}
