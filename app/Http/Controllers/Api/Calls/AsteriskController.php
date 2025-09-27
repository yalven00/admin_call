<?php

namespace App\Http\Controllers\Api\Calls;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Calls\CallsAsteriskRoom;
use Illuminate\Support\Facades\Auth;

use App\Services\Matrix\UsersInPublicRoomsService;
use App\Services\Matrix\UsersWhoSharePrivateRoomsService;

class AsteriskController extends Controller
{
    public function newRoom(Request $request)
    {
        return 1;
    }

    /**
     * @OA\Get(
     *     path="/api/asterisk/rooms_online",
     *     summary="Список комнат Matrix с запущенной конференцией в Aserisk (занятые комнаты)",
     *     tags={"asterisk"},
     *     security={
     *         {"bearerAuth": {}}
     *     },
     *     @OA\Response(
     *         response="200",
     *         description="The data"
     *     )
     * )
     */

    public function index(Request $request, UsersInPublicRoomsService $usersInPublicRoomsService, UsersWhoSharePrivateRoomsService $usersWhoSharePrivateRoomsService)
    {
        $rooms = $usersInPublicRoomsService->query()->select('room_id')->get()->map(function ($room) { return $room->room_id; })->toArray();
        $rooms = array_merge($rooms, $usersWhoSharePrivateRoomsService->query()->select('room_id')->get()->map(function ($room) { return $room->room_id; })->toArray());
        return CallsAsteriskRoom::query()->whereIn('matrix_room', $rooms)->get();
    }

    public function store(Request $request)
    {
        $roomId = 3000;
        if ($room = CallsAsteriskRoom::query()->orderBy('asterisk_room', 'desc')->first()) {
            $roomId = $room->asterisk_room + 1;
        }
        return CallsAsteriskRoom::query()->create([
            'asterisk_room' => $roomId,
            'matrix_room' => $request->post('matrix_room'),
            'created_by' => Auth::user()->id,
        ]);
    }

    public function show($id)
    {
        return CallsAsteriskRoom::query()->findOrFail($id);
    }

    public function update(Request $request, CallsAsteriskRoom $room)
    {
        $room->update([
            'matrix_room' => $request->post('matrix_room'),
        ]);

        return $room;
    }

    public function destroy(CallsAsteriskRoom $room)
    {
        $room->delete();
    }

    /**
     * @OA\Get(
     *     path="/api/asterisk/by_matrix/{roomId}",
     *     summary="Комната в Asterisk по roomId Matrix",
     *     tags={"asterisk"},
     *     @OA\Parameter(
     *         description="roomId Matrix",
     *         in="path",
     *         name="roomId",
     *         required=true,
     *         @OA\Schema(type="string"),
     *         @OA\Examples(example="string", value="!zsEGOlwRAgpfOjTzOJ:matrix.shvetsov.tech", summary="-"),
     *     ),
     *     security={
     *         {"bearerAuth": {}}
     *     },
     *     @OA\Response(
     *         response="200",
     *         description="The data"
     *     )
     * )
     */

    public function getSipByMatrix($roomId)
    {
        return CallsAsteriskRoom::query()->where('matrix_room', $roomId)->firstOrFail();
    }

    /**
     * @OA\Post(
     *     path="/api/asterisk/by_matrix/{roomId}",
     *     summary="Создать комнату в Asterisk по roomId Matrix",
     *     tags={"asterisk"},
     *     @OA\Parameter(
     *         description="roomId Matrix",
     *         in="path",
     *         name="roomId",
     *         required=true,
     *         @OA\Schema(type="string"),
     *         @OA\Examples(example="string", value="!zsEGOlwRAgpfOjTzOJ:matrix.shvetsov.tech", summary="-"),
     *     ),
     *     security={
     *         {"bearerAuth": {}}
     *     },
     *     @OA\Response(
     *         response="200",
     *         description="The data"
     *     )
     * )
     */

    public function setSipByMatrix($roomId)
    {
        if (empty($roomId)) {
            return false;
        }
        if ($room = CallsAsteriskRoom::query()->where('matrix_room', $roomId)->first()) {
            return $room;
        } else {
            $asteriskRoom = 3000;
            if ($room = CallsAsteriskRoom::query()->orderBy('asterisk_room', 'desc')->first()) {
                $asteriskRoom = $room->asterisk_room + 1;
            }
            return CallsAsteriskRoom::query()->create([
                'asterisk_room' => $asteriskRoom,
                'matrix_room' => $roomId,
                'created_by' => Auth::user()->id,
            ]);
        }
    }

    /**
     * @OA\Delete(
     *     path="/api/asterisk/by_matrix/{roomId}",
     *     summary="Завершение звонка по roomId Matrix",
     *     tags={"asterisk"},
     *     @OA\Parameter(
     *         description="roomId Matrix",
     *         in="path",
     *         name="roomId",
     *         required=true,
     *         @OA\Schema(type="string"),
     *         @OA\Examples(example="string", value="!zsEGOlwRAgpfOjTzOJ:matrix.shvetsov.tech", summary="-")
     *     ),
     *     security={
     *         {"bearerAuth": {}}
     *     },
     *     @OA\Response(
     *         response=200,
     *         description="OK",
     *     )
     * )
     */

    public function removeSipByMatrix($roomId)
    {
        if ($room = $this->getSipByMatrix($roomId)) {
            return $room->delete();
        }
        return false;
    }
}
