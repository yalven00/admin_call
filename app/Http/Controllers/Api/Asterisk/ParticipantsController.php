<?php

namespace App\Http\Controllers\Api\Asterisk;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Calls\CallSipUser;

class ParticipantsController extends Controller
{
    /**
     * @OA\Get(
     *     path="/api/asterisk/participants",
     *     tags={"asterisk participants"},
     *     summary="Список коннектов",
     *     @OA\Parameter(
     *         description="Фильтр по комнате",
     *         in="query",
     *         name="room",
     *         @OA\Schema(type="string"),
     *         @OA\Examples(example="empty", value="", summary="empty"),
     *         @OA\Examples(example="string", value="3000", summary="filter"),
     *     ),
     *     @OA\Response(
     *         response="200",
     *         description="The data"
     *     )
     * )
     */
    public function index(Request $request)
    {
        $data = json_decode(file_get_contents(getenv('ASTERISK_PARTICIPANTS_URL')));
        if ($request->has('room')) {
            $data = array_filter($data, function($val, $key) use ($request) {return $val->room == $request->get('room');}, ARRAY_FILTER_USE_BOTH);
        }
        $numbers = [];
        foreach ($data as $item) {
            $numbers[$item->callerId] = true;
        }
        if (!empty($numbers)) {
            $users = CallSipUser::query()->whereIn('number', array_keys($numbers))->with('user')->get();
            $usersByNumber = [];
            foreach ($users as $user) {
                $usersByNumber[$user->number] = $user->user;
            }
            foreach ($data as $key => $item) {
                $data[$key]->name = isset($usersByNumber[$item->callerId]) ? $usersByNumber[$item->callerId]->name : null;
                //$data[$key]->user = isset($usersByNumber[$item->callerId]) ? $usersByNumber[$item->callerId] : null;
            }
        }
        return $data;
    }

    /**
     * @OA\Get(
     *     path="/api/asterisk/participants/{id}",
     *     summary="Информация о коннекте (label)",
     *     tags={"asterisk participants"},
     *     @OA\Parameter(
     *         description="label коннекта",
     *         in="path",
     *         name="id",
     *         required=true,
     *         @OA\Schema(type="string"),
     *         @OA\Examples(example="string", value="1670916701.57", summary="-"),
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
    public function show($id)
    {
        $item = json_decode(file_get_contents(str_replace('@ID@', $id, getenv('ASTERISK_PARTICIPANT_URL'))));
        $user = CallSipUser::query()->where('number', $item->callerId)->with('user')->first();
        $item->name = $user->user->name;
        //$item->user = $user->user;
        return $item;
    }
}
