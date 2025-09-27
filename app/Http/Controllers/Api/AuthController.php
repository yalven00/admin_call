<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Http\Resources\User\UserResource;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use App\Services\MatrixService;

/**
* @OA\SecurityScheme(
*      securityScheme="bearerAuth",
*      in="header",
*      name="bearerAuth",
*      type="http",
*      scheme="bearer",
*      bearerFormat="JWT",
* ),
*/

class AuthController extends Controller
{
    /**
     * @OA\Post(
     *     path="/api/auth/login",
     *     tags={"auth"},
     *     summary="Авторизация",
     *     @OA\Parameter(
     *         description="E-mail или логин",
     *         in="query",
     *         name="email",
     *         required=true,
     *         @OA\Schema(type="string"),
     *         @OA\Examples(example="string", value="test1@tst.ts", summary="E-mail или логин"),
     *     ),
     *     @OA\Parameter(
     *         description="Пароль",
     *         in="query",
     *         name="password",
     *         required=true,
     *         @OA\Schema(type="string"),
     *         @OA\Examples(example="string", value="qwe123", summary="Пароль"),
     *     ),
     *     @OA\Response(
     *         response="200",
     *         description="The data"
     *     )
     * )
     */
    public function login(Request $request, MatrixService $matrixService)
    {
        $credentials = $request->only('email', 'password');
        $credentials['blocked'] = 0;
        if ($token = $this->guard()->attempt($credentials)) {
            $matrixService->checkAuth($request->get('email'), $request->get('password'));
            return response()->json(['status' => 'success'], 200)->header('Authorization', $token)->header('X_AUTH_TOKEN', $token);
        }
        return response()->json(['error' => 'login_error'], 401);
    }

    public function logout()
    {
        $this->guard()->logout();
        return response()->json([
            'status' => 'success',
            'msg' => 'Logged out Successfully.'
        ], 200);
    }

    /**
     * @OA\Get(
     *     path="/api/auth/user",
     *     tags={"auth"},
     *     summary="Информация о пользователе",
     *     security={
     *         {"bearerAuth": {}}
     *     },
     *     @OA\Response(
     *         response="200",
     *         description="The data"
     *     )
     * )
     */
    public function user(Request $request)
    {
        return new UserResource($request->user());
    }

    /**
     * @OA\Get(
     *     path="/api/auth/refresh",
     *     tags={"auth"},
     *     summary="refresh token",
     *     security={
     *         {"bearerAuth": {}}
     *     },
     *     @OA\Response(
     *         response="200",
     *         description="The data"
     *     )
     * )
     */
    public function refresh()
    {
        if ($token = $this->guard()->refresh()) {
            return response()
                ->json(['status' => 'success'], 200)
                ->header('Authorization', $token)
                ->header('X_AUTH_TOKEN', $token);
        }
        return response()->json(['error' => 'refresh_token_error'], 401);
    }

    private function guard()
    {
        return Auth::guard('api');
    }
}
