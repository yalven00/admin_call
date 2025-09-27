<?php

namespace App\Policies\Tasks;

use App\Models\Tasks\Events\Event;
use App\Models\User;
use Illuminate\Auth\Access\HandlesAuthorization;
use Illuminate\Auth\Access\Response;

class EventPolicy
{
    use HandlesAuthorization;

    /**
     * Determine whether the user can view any models.
     *
     * @param  Event $event
     * @return Response|bool
     */
    public function viewAny(Event $event)
    {
        //
    }

    /**
     * Determine whether the user can view the model.
     *
     * @param  User  $user
     * @param  Event $event
     * @return Response|bool
     */
    public function show(User $user, Event $event)
    {
        return true;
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
     * @param  Event $event
     * @return Response|bool
     */
    public function update(User $user, Event $event)
    {
        return $event->user_id === $user->id;
    }

    /**
     * Determine whether the user can delete the model.
     *
     * @param  User  $user
     * @param  Event $event
     * @return Response|bool
     */
    public function destroy(User $user, Event $event)
    {
        return $event->user_id === $user->id;
    }
}
