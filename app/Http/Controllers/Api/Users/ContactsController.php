<?php

namespace App\Http\Controllers\Api\Users;

use App\Http\Controllers\Controller;
use App\Models\Users\Contact;
use Auth;
use Illuminate\Http\Request;
use App\Services\UserService;

class ContactsController extends Controller
{
    /**
     * @OA\Get(
     *     path="/api/user/contacts",
     *     summary="Список контактов",
     *     tags={"user contacts"},
     *     security={
     *         {"bearerAuth": {}}
     *     },
     *     @OA\Response(
     *         response=200,
     *         description="OK",
     *         @OA\JsonContent(
     *         )
     *     )
     * )
     */
    public function index()
    {
        return Contact::query()
            ->where('user_id', Auth::user()->id)
            ->orderBy('verified_at', 'desc')
            ->get();
    }

    /**
     * @OA\Post(
     *     path="/api/user/contacts",
     *     summary="Добавить контакт",
     *     tags={"user contacts"},
     *     @OA\RequestBody(
     *         description="Input data format",
     *         @OA\MediaType(
     *             mediaType="application/x-www-form-urlencoded",
     *             @OA\Schema(
     *                 type="object",
     *                 @OA\Property(
     *                     property="type",
     *                     description="Тип контакта (1 - e-mail, 2 - телефон)",
     *                     type="integer",
     *                 ),
     *                 @OA\Property(
     *                     property="contact",
     *                     description="Значение контакта (e-mail или телефон)",
     *                     type="string"
     *                 )
     *             )
     *         )
     *     ),
     *     security={
     *         {"bearerAuth": {}}
     *     },
     *     @OA\Response(
     *         response=200,
     *         description="OK",
     *         @OA\JsonContent(
     *         )
     *     )
     * )
     */
    public function store(Request $request, UserService $userService)
    {
        $res = Contact::query()->create([
            'user_id' => Auth::user()->id,
            'type' => (int) $request->input('type'),
            'contact' => $request->input('contact'),
        ]);
        $text = $userService->sendCode($res->contact, $res->type == 1);
        $res->setAttribute('validate_text', $text);
        return $res;
    }

    /**
     * @OA\Get(
     *     path="/api/user/contacts/{id}",
     *     summary="Просмотр контактов другого пользователя?!",
     *     tags={"user contacts"},
     *     @OA\Parameter(
     *         description="ID контакта",
     *         in="path",
     *         name="id",
     *         required=true,
     *         @OA\Schema(type="integer"),
     *         @OA\Examples(example="integer", value="2", summary="-")
     *     ),
     *     security={
     *         {"bearerAuth": {}}
     *     },
     *     @OA\Response(
     *         response=200,
     *         description="OK",
     *         @OA\JsonContent(
     *         )
     *     )
     * )
     */
    public function show(Request $request, $id)
    {
        return Contact::query()->whereId($id)->first();
    }

    /**
     * @OA\Put(
     *     path="/api/user/contacts/{id}",
     *     summary="Редактировать контакт",
     *     tags={"user contacts"},
     *     @OA\Parameter(
     *         description="ID контакта",
     *         in="path",
     *         name="id",
     *         required=true,
     *         @OA\Schema(type="integer"),
     *         @OA\Examples(example="integer", value="2", summary="-")
     *     ),
     *     @OA\RequestBody(
     *         description="Input data format",
     *         @OA\MediaType(
     *             mediaType="application/x-www-form-urlencoded",
     *             @OA\Schema(
     *                 type="object",
     *                 @OA\Property(
     *                     property="type",
     *                     description="Тип контакта (1 - e-mail, 2 - телефон)",
     *                     type="integer",
     *                 ),
     *                 @OA\Property(
     *                     property="contact",
     *                     description="Значение контакта (e-mail или телефон)",
     *                     type="string"
     *                 )
     *             )
     *         )
     *     ),
     *     security={
     *         {"bearerAuth": {}}
     *     },
     *     @OA\Response(
     *         response=200,
     *         description="OK",
     *         @OA\JsonContent(
     *         )
     *     )
     * )
     */
    public function update($id, Request $request, UserService $userService)
    {
        $res = Contact::query()->findOrFail($id);
        $res->update([
            'contact' => $request->input('contact'),
            'validate' => null,
        ] + ($request->has('type') ? ['type' => (int) $request->input('type'),] : []));
        $text = $userService->sendCode($res->contact, $res->type == 1);
        $res->setAttribute('validate_text', $text);
        return $res;
    }

    /**
     * @OA\Delete(
     *     path="/api/user/contacts/{id}",
     *     summary="Удалить контакот",
     *     tags={"user contacts"},
     *     @OA\Parameter(
     *         description="ID контакта",
     *         in="path",
     *         name="id",
     *         required=true,
     *         @OA\Schema(type="integer"),
     *         @OA\Examples(example="integer", value="2", summary="-")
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
    public function destroy($id)
    {
        Contact::query()->findOrFail($id)->delete();
    }

    /**
     * @OA\Post(
     *     path="/api/user/contacts/check_code",
     *     summary="Подтвердить контакт кодом",
     *     tags={"user contacts"},
     *     @OA\RequestBody(
     *         description="Input data format",
     *         @OA\MediaType(
     *             mediaType="application/x-www-form-urlencoded",
     *             @OA\Schema(
     *                 type="object",
     *                 @OA\Property(
     *                     property="code",
     *                     description="Проверочный код",
     *                     type="integer",
     *                 ),
     *                 @OA\Property(
     *                     property="contact",
     *                     description="Значение контакта (e-mail или телефон)",
     *                     type="string"
     *                 )
     *             )
     *         )
     *     ),
     *     security={
     *         {"bearerAuth": {}}
     *     },
     *     @OA\Response(
     *         response=200,
     *         description="OK",
     *         @OA\JsonContent(
     *         )
     *     )
     * )
     */
    public function checkCode(Request $request, UserService $userService)
    {
        $res = Contact::query()->where('user_id', Auth::user()->id)->where('contact', $request->input('contact'))->first();
        if ($userService->checkCode($request->input('contact'), $request->input('code'))) {
            $res->update(['verified_at' => date('Y-m-d H:i:s')]);
            return ['sucess' => true];
        }
        return response()->json(['sucess' => false, 'error' => 'check_code_error'], 400);
    }
}
