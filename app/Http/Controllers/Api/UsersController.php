<?php

namespace App\Http\Controllers\Api;

use App\Filters\Users\FilterSipNumber;
use App\Filters\Users\FilterSearch;
use App\Http\Controllers\Controller;
use App\Http\Requests\User\ResourceIndexRequest;
use App\Http\Resources\User\UserResource;
use App\Imports\UsersImport;
use App\Models\User;
use App\Models\UserCheckcode;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use Maatwebsite\Excel\Facades\Excel;
use Spatie\Permission\Models\Permission;
use Spatie\Permission\Models\Role;
use Spatie\QueryBuilder\QueryBuilder;
use Spatie\QueryBuilder\AllowedFilter;
use Illuminate\Support\Str;
use Illuminate\Support\Facades\Validator;
use Illuminate\Support\Facades\Mail;
use App\Mail\Mailer;
use App\Services\UserService;

class UsersController extends Controller
{
    /**
     * @param IndexRequest $request
     * @return \Illuminate\Http\Resources\Json\AnonymousResourceCollection
     * @OA\Get(
     *     path="/api/users",
     *     summary="Список пользователей",
     *     tags={"user"},
     *     @OA\Parameter(
     *         description="Поиск",
     *         in="query",
     *         name="filter[search]",
     *         @OA\Schema(type="string"),
     *         @OA\Examples(example="string", value="test1@tst.ts", summary="-"),
     *     ),
     *     security={
     *         {"bearerAuth": {}}
     *     },
     *     @OA\Response(
     *         response=200,
     *         description="OK",
     *         @OA\JsonContent(
     *             type="array",
     *             @OA\Items(ref="#/components/schemas/User")
     *         )
     *     )
     * )
     */
    public function index(ResourceIndexRequest $request)
    {
        $data = $request->validated();

        $query = User::query()->with('roles', 'permissions', 'sip');

//        $fields  = !empty($data['fields'])? $data['fields'][0] ?? []: [];

        $builder = QueryBuilder::for($query)
//            ->allowedFields(explode(',', $fields))
            ->allowedFilters([
                'name',
                'email',
                'number',
                'position',
                'department',
                //....

                AllowedFilter::exact('mu', 'matrix_user'),
                AllowedFilter::custom('sip', new FilterSipNumber()),
                AllowedFilter::custom('search', new FilterSearch()),
            ]);

        foreach ($request->getSorts() as $column => $direction) {
            $builder->orderBy($column, $direction);
        }

        $builder = $builder->paginate($data['perPage'] ?? 10)
            ->appends($request->query());

        return UserResource::collection($builder);
    }

    /**
     * @OA\Get(
     *     path="/api/user/{id}",
     *     summary="Информация о пользователе",
     *     tags={"user"},
     *     @OA\Parameter(
     *         description="ID пользователя",
     *         in="path",
     *         name="id",
     *         required=true,
     *         @OA\Schema(type="integer"),
     *         @OA\Examples(example="integer", value="2", summary="-"),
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
        $user = User::query()->with('contacts')->findOrFail($id);
        
        $contacts = $user->contacts->toArray();
        $user->__unset('contacts');
        $user->setAttribute('emails', array_filter($contacts, function($c) { return $c['type'] == 1; }),);
        $user->setAttribute('phones', array_filter($contacts, function($c) { return $c['type'] == 2; }),);

        $isAdmin = Auth::user()->hasPermissionTo('users.*');

        if ($isAdmin) {
            $result = $user->toArray();
            $result['token'] = Auth::login($user);
            return $result;
        } else {
            return $user;
        }
    }

    public function find(ResourceIndexRequest $request)
    {
        //todo для поиска использовать метод index
        $query = User::query();
        $emptyResult = true;
        $findBy = ['number', 'email'];
        foreach ($findBy as $findField) {
            if ($request->get($findField)) {
                if ($findField == 'number') {
                    $query->whereIn($findField, [$request->get($findField), '7' . $request->get($findField), '8' . $request->get($findField)]);
                } else {
                    $query->where($findField, '=', $request->get($findField));
                }
                $emptyResult = false;
            }
        }
        if ($request->has('search')) {
            $query->where('name', 'ilike', '%' . $request->get('search') . '%');
            $emptyResult = false;
        }
        if ($request->has('matrixUID')) {
            $query->where('matrix_user', $request->get('matrixUID'));
            $emptyResult = false;
        }
        if ($emptyResult) {
            $query->where('id', '=', 0);
        }
        return $query->paginate(5);
    }

    public function store(Request $request)
    {
        $this->validateUser($request);

        $name = '';
        foreach (['last_name', 'first_name', 'second_name'] as $namePart) {
            $name .= empty($request->get($namePart)) || $request->get($namePart) == 'null' ? '' : (empty($name) ? '' : ' ') . $request->get($namePart);
        }

        $user = User::query()->create([
            'name' => empty($name) ? $request->get('name') : $name,
            'email' => $request->get('email'),
            'number' => $request->get('number'),
            'password' => Hash::make($request->get('password')),
            'position' => $request->get('position'),
            'department' => $request->get('department'),
            'snils' => $request->get('snils'),
            'first_name' => $request->get('first_name'),
            'second_name' => $request->get('second_name'),
            'last_name' => $request->get('last_name'),
            'matrix_password' => $request->get('matrix_password'),
        ]);
        $roles = Role::findMany(json_decode($request->get('roles')));
        $user->syncRoles($roles);
        $permissions = Permission::findMany(json_decode($request->get('permissions')));
        $user->syncPermissions($permissions);
        return $user->toJson();
    }

    public function update($id, Request $request)
    {
        $user = User::query()->findOrFail($id);

        $this->validateUser($request, false, !empty($request->input('email')) && $user->email != $request->input('email'));

        $name = '';
        foreach (['last_name', 'first_name', 'second_name'] as $namePart) {
            $name .= empty($request->input($namePart)) || $request->input($namePart) == 'null' ? '' : (empty($name) ? '' : ' ') . $request->input($namePart);
        }

        $attributes = [
            'name' => empty($name) ? $request->input('name') : $name,
            'email' => $request->input('email'),
            'number' => $request->input('number'),
            'position' => $request->input('position'),
            'department' => $request->input('department'),
            'snils' => $request->input('snils'),
            'first_name' => $request->input('first_name'),
            'second_name' => $request->input('second_name'),
            'last_name' => $request->input('last_name'),
            'matrix_password' => $request->input('matrix_password'),
        ];
        foreach ($attributes as $key => $val) {
            if (!$request->has($key) && empty($val) || $val == null) {
                unset($attributes[$key]);
            }
        }
        $password = $request->input('password');
        if (!empty($password)) {
            $attributes['password'] = Hash::make($password);
        }
        $fileSrc = null;
        if (!empty($request->file('file'))) {
            $file = $request->file('file');
            if ($fileInfo = saveFile($file, 'user')) {
                $fileSrc = $fileInfo['src'];
            }
        }
        if ($fileSrc) {
            $attributes['file'] = $fileSrc;
        }
        if ($request->has('file_del') && $request->input('file_del')) {
            $attributes['file'] = null;
            if ($user->file) {
                deleteFile($user->file);
            }
        }
        $user->update($attributes);
        if ($request->has('roles')) {
            $roles = Role::findMany(json_decode($request->input('roles')));
            $user->syncRoles($roles);
        }
        if ($request->has('permissions')) {
            $permissions = Permission::findMany(json_decode($request->input('permissions')));
            $user->syncPermissions($permissions);
        }
        return $user;
    }

    public function destroy($id)
    {
        User::query()->findOrFail($id)->delete();
    }

    protected function validateUser(Request $request, $isNew = true, $checkNewEmail = false)
    {
        $validationRules = [
            //'name' => 'required|string',
            //'first_name' => 'required|string',
            //'last_name' => 'required|string',
            'email' => $isNew ? 'required|email|unique:users' : 'nullable|email' . ($checkNewEmail ? '|unique:users' : ''),
            'password' => $isNew ? 'required|string|min:6' : 'nullable|string|min:6'
        ];
        $validationMessages = [
            'email.unique' => "Пользователь с таким E-mail уже создан",
            'password.min' => "Пароль должен быть не менее 6 символов"
        ];
        $this->validate($request, $validationRules, $validationMessages);
    }

    public function toggleBlock(User $user)
    {
        $user->update(['blocked' => $user->blocked ? 0 : 1]);
    }

    /**
     * @OA\Post(
     *     path="/api/user/import",
     *     summary="Импорт пользователей",
     *     tags={"user"},
     *     @OA\RequestBody(
     *         required=true,
     *         @OA\MediaType(
     *             mediaType="multipart/form-data",
     *             @OA\Schema(
     *                 @OA\Property(
     *                     description="file to upload",
     *                     property="file",
     *                     type="file",
     *                     format="file",
     *                 ),
     *             )
     *         )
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

    public function import(Request $request)
    {
        $result = ['sucess' => true];

        try {
            Excel::import(new UsersImport, $request->file('file'));
            /*try {
                (new \App\Console\Commands\Calls\UserMakeSip)->handle();
            } catch (\Exception $e) {}*/
        } catch (\Exception $e) {
            $result = ['sucess' => false, 'error' => $e->getMessage()];
        }

        return $result;
    }

    /**
     * @OA\Get(
     *     path="/api/user/send_code",
     *     tags={"user"},
     *     summary="Отправка кода",
     *     @OA\Parameter(
     *         description="E-mail",
     *         in="query",
     *         name="email",
     *         required=true,
     *         @OA\Schema(type="string"),
     *         @OA\Examples(example="string", value="test1@tst.ts", summary="-"),
     *     ),
     *     @OA\Response(
     *         response="200",
     *         description="The data"
     *     )
     * )
     */

    public function sendCode(Request $request, UserService $userService)
    {
        if ($request->has('number')) {
            if ($errors = validateData($request->all(), ['number' => 'required'])) {
                return response()->json(['sucess' => false, 'data' => ['errors' => $errors]], 400);
            }
        } else {
            if ($errors = validateData($request->all(), ['email' => 'required|email'])) {
                return response()->json(['sucess' => false, 'data' => ['errors' => $errors]], 400);
            }
        }

        if ($request->has('email') || $request->has('number')) {
            $text = $userService->sendCode($request->has('email') ? $request->input('email') : $request->input('number'), $request->has('email'));
            return ['sucess' => true, 'sucess_text' => $text];
        }

        return response()->json(['sucess' => false, 'error' => 'send_code_error'], 400);
    }

    /**
     * @OA\Post(
     *     path="/api/user/check_code",
     *     tags={"user"},
     *     summary="Проверка кода",
     *     @OA\RequestBody(
     *         required=true,
     *         @OA\MediaType(
     *             mediaType="multipart/form-data",
     *             @OA\Schema(
     *                 @OA\Property(
     *                     description="E-mail",
     *                     property="email",
     *                     type="string",
     *                     example="test1@tst.ts"
     *                 ),
     *                 @OA\Property(
     *                     description="Код в письме или СМС",
     *                     property="code",
     *                     type="string",
     *                     example="1234"
     *                 ),
     *             )
     *         )
     *     ),
     *     @OA\Response(
     *         response="200",
     *         description="The data"
     *     )
     * )
     */

     public function checkCode(Request $request, UserService $userService)
     {
        if ($errors = validateData($request->all(), [
                'code' => 'required|string|size:4'
            ], [
                'code.integer' => 'Введен неверный код',
                'code.size' => 'Введен неверный код',
            ])) {
            return response()->json(['sucess' => false, 'data' => ['errors' => $errors]], 400);
        }
        if ($request->has('number')) {
            if ($errors = validateData($request->all(), [
                'number' => 'required|integer|min:70000000000|max:79999999999'
            ], [
                'number.min' => 'Введен неверный номер',
                'number.max' => 'Введен неверный номер',
                'number.integer' => 'Введен неверный номер',
            ])) {
                return response()->json(['sucess' => false, 'data' => ['errors' => $errors]], 400);
            }
        } else {
            if ($errors = validateData($request->all(), ['email' => 'required|email'])) {
                return response()->json(['sucess' => false, 'data' => ['errors' => $errors]], 400);
            }
        }
        if (($request->has('email') || $request->has('number')) && $request->has('code')) {
            //check code
            if ($userService->checkCode($request->has('email') ? $request->post('email') : $request->has('number'), $request->all()['code'])) {
                return ['sucess' => true];
            }
            /*if (strlen($request->post('code')) == 4) {
                return ['sucess' => true];
            }*/
        }
 
        return response()->json(['sucess' => false, 'error' => 'check_code_error'], 400);
     }

     /**
     * @OA\Get(
     *     path="/api/user/register",
     *     tags={"user"},
     *     summary="Проверка занят ли E-mail или телефон",
     *     @OA\Parameter(
     *         description="E-mail",
     *         in="query",
     *         name="email",
     *         @OA\Schema(type="string"),
     *         @OA\Examples(example="string", value="test1@tst.ts", summary="-"),
     *     ),
     *     @OA\Parameter(
     *         description="Номер телефона",
     *         in="query",
     *         name="number",
     *         @OA\Schema(type="string"),
     *         @OA\Examples(example="string", value="79876543210", summary="-"),
     *     ),
     *     @OA\Response(
     *         response="200",
     *         description="The data"
     *     )
     * )
     */

    public function checkRegister(Request $request)
    {
        if ($request->has('number')) {
            if ($errors = validateData($request->all(), [
                'number' => 'required|integer|min:70000000000|max:79999999999|unique:users'
            ], [
                'number.min' => 'Введен неверный номер',
                'number.max' => 'Введен неверный номер',
                'number.integer' => 'Введен неверный номер',
            ])) {
                return response()->json(['sucess' => false, 'data' => ['errors' => $errors]], 400);
            }
        } 
        if ($request->has('email')) {
            if ($errors = validateData($request->all(), ['email' => 'required|email|unique:users'])) {
                return response()->json(['sucess' => false, 'data' => ['errors' => $errors]], 400);
            }
        }
        return ['sucess' => true];
    }

    /**
     * @OA\Post(
     *     path="/api/user/register",
     *     tags={"user"},
     *     summary="Регистрация",
     *     @OA\RequestBody(
     *         required=true,
     *         @OA\MediaType(
     *             mediaType="multipart/form-data",
     *             @OA\Schema(
     *                 @OA\Property(
     *                     description="E-mail",
     *                     property="email",
     *                     type="string",
     *                     example="test1@tst.ts"
     *                 ),
     *                 @OA\Property(
     *                     description="Код в письме или СМС",
     *                     property="code",
     *                     type="string",
     *                     example="1234"
     *                 ),
     *                 @OA\Property(
     *                     description="Пароль",
     *                     property="password",
     *                     type="string",
     *                     example="qwe123"
     *                 ),
     *                 @OA\Property(
     *                     description="Фото",
     *                     property="file",
     *                     type="file",
     *                     format="file",
     *                 ),
     *                 @OA\Property(
     *                     description="Имя",
     *                     property="first_name",
     *                     type="string",
     *                     example="Иван"
     *                 ),
     *                 @OA\Property(
     *                     description="Фамилия",
     *                     property="last_name",
     *                     type="string",
     *                     example="Иванов"
     *                 ),
     *             )
     *         )
     *     ),
     *     @OA\Response(
     *         response="200",
     *         description="The data"
     *     )
     * )
     */

    public function register(Request $request)
    {
        if ($request->has('code')) {
            //check code

            if ($errors = validateData($request->all(), [
                    'email' => 'required|email|unique:users',
                    'number' => 'nullable|integer|min:70000000000|max:79999999999|unique:users',
                    'password' => 'required|string|min:6',
                    'code' => 'required|string|size:4',
                    'first_name' => 'required',
                    'last_name' => 'required',
                ], [
                    'code.integer' => 'Введен неверный код', 'code.size' => 'Введен неверный код',
                    'number.min' => 'Введен неверный номер', 'number.max' => 'Введен неверный номер', 'number.integer' => 'Введен неверный номер',
                ])
            ) {
                return response()->json(['sucess' => false, 'data' => ['errors' => $errors]], 400);
            }

            $fileSrc = null;
            if (!empty($request->file('file'))) {
                $file = $request->file('file');
                if ($fileInfo = saveFile($file, 'user')) {
                    $fileSrc = $fileInfo['src'];
                }
            }

            $user = User::query()->create([
                'name' => $request->post('first_name') . ' ' . $request->post('last_name'),
                'email' => $request->post('email'),
                'number' => $request->has('number') ? $request->post('number') : '',
                'password' => Hash::make($request->post('password')),
                'first_name' => $request->post('first_name'),
                'last_name' => $request->post('last_name'),
                'matrix_password' => $request->post('password'), // Str::random(10),
                'file' => $fileSrc,
            ]);
            return ['sucess' => true, 'data' => $user];
        } else {
            if ($errors = validateData($request->all(), [
                    'email' => 'required|email|unique:users',
                    'number' => 'nullable|integer|min:70000000000|max:79999999999|unique:users',
                ], [
                    'number.min' => 'Введен неверный номер', 'number.max' => 'Введен неверный номер', 'number.integer' => 'Введен неверный номер',
                ])
            ) {
                return response()->json(['sucess' => false, 'data' => ['errors' => $errors]], 400);
            }
            return $this->sendCode($request);
        }

        return response()->json(['sucess' => false, 'error' => 'register_error'], 400);
    }

    /**
     * @OA\Put(
     *     path="/api/user/password",
     *     tags={"user"},
     *     summary="Изменение пароля",
     *     @OA\Parameter(
     *         description="Старый пароль",
     *         in="query",
     *         name="password_old",
     *         required=true,
     *         @OA\Schema(type="string"),
     *         @OA\Examples(example="string", value="qwe123", summary="-"),
     *     ),
     *     @OA\Parameter(
     *         description="Новый пароль",
     *         in="query",
     *         name="password",
     *         required=true,
     *         @OA\Schema(type="string"),
     *         @OA\Examples(example="string", value="qwe123", summary="-"),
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

    public function password(Request $request)
    {
        if ($errors = validateData($request->all(), [
            'password_old' => 'required|current_password',
            'password' => 'required',
        ], [
            'password_old.required' => 'Старый пароль обязателен для заполнения',
            'password.required' => 'Новый пароль обязателен для заполнения',
        ])) {
            return response()->json(['sucess' => false, 'data' => ['errors' => $errors]], 400);
        }
        $user = Auth::user();
        $user->update(['password' => Hash::make($request->all()['password'])]);
        return ['sucess' => true, 'data' => $user];
    }

    /**
     * @OA\Post(
     *     path="/api/user/restore",
     *     tags={"user"},
     *     summary="Восстановление пароля",
     *     @OA\RequestBody(
     *         required=true,
     *         @OA\MediaType(
     *             mediaType="multipart/form-data",
     *             @OA\Schema(
     *                 @OA\Property(
     *                     description="E-mail",
     *                     property="email",
     *                     type="string",
     *                     example="test1@tst.ts"
     *                 ),
     *                 @OA\Property(
     *                     description="Код в письме или СМС",
     *                     property="code",
     *                     type="string",
     *                     example="1234"
     *                 ),
     *                 @OA\Property(
     *                     description="Пароль",
     *                     property="password",
     *                     type="string",
     *                     example="qwe123"
     *                 ),
     *             )
     *         )
     *     ),
     *     @OA\Response(
     *         response="200",
     *         description="The data"
     *     )
     * )
    */

    public function restore(Request $request)
    {
        if ($errors = validateData($request->all(), [
                'email' => 'required|email|exists:users',
                'number' => 'nullable|integer|min:70000000000|max:79999999999|exists:users',
                'password' => 'required|string|min:6',
                'code' => 'required|string|size:4',
            ], [
                'code.integer' => 'Введен неверный код', 'code.size' => 'Введен неверный код',
                'number.min' => 'Введен неверный номер', 'number.max' => 'Введен неверный номер', 'number.integer' => 'Введен неверный номер',
            ])
        ) {
            return response()->json(['sucess' => false, 'data' => ['errors' => $errors]], 400);
        }
        
        $query = User::query();
        $emptyResult = true;
        $findBy = ['number', 'email'];
        foreach ($findBy as $findField) {
            if ($request->get($findField)) {
                if ($findField == 'number') {
                    $query->whereIn($findField, [$request->get($findField), '7' . $request->get($findField), '8' . $request->get($findField)]);
                } else {
                    $query->where($findField, '=', $request->get($findField));
                }
                $emptyResult = false;
            }
        }
        if ($emptyResult) {
            $query->where('id', '=', 0);
        }
        
        if ($user = $query->first()) {
            $user->update(['password' => Hash::make($request->all()['password'])]);
            return ['sucess' => true, 'data' => $user];
        }

        return response()->json(['sucess' => false, 'error' => 'restore_error'], 400);
    }

    /**
     * @OA\Post(
     *     path="/api/user/profile",
     *     tags={"user"},
     *     summary="Изменение профиля",
     *     @OA\RequestBody(
     *         required=true,
     *         @OA\MediaType(
     *             mediaType="multipart/form-data",
     *             @OA\Schema(
     *                 @OA\Property(
     *                     description="E-mail",
     *                     property="email",
     *                     type="string",
     *                     example="test1@tst.ts"
     *                 ),
     *                 @OA\Property(
     *                     description="Телефон",
     *                     property="number",
     *                     type="string",
     *                     example=""
     *                 ),
     *                 @OA\Property(
     *                     description="Должность",
     *                     property="position",
     *                     type="string",
     *                     example=""
     *                 ),
     *                 @OA\Property(
     *                     description="Отдел",
     *                     property="department",
     *                     type="string",
     *                     example=""
     *                 ),
     *                 @OA\Property(
     *                     description="СНИЛС",
     *                     property="snils",
     *                     type="string",
     *                     example=""
     *                 ),
     *                 @OA\Property(
     *                     description="Имя",
     *                     property="first_name",
     *                     type="string",
     *                     example="Иван"
     *                 ),
     *                 @OA\Property(
     *                     description="Фамилия",
     *                     property="last_name",
     *                     type="string",
     *                     example="Иванов"
     *                 ),
     *                 @OA\Property(
     *                     description="Отчество",
     *                     property="second_name",
     *                     type="string",
     *                     example=""
     *                 ),
     *                 @OA\Property(
     *                     description="Фото",
     *                     property="file",
     *                     type="file",
     *                     format="file",
     *                 ),
     *                 @OA\Property(
     *                     description="Удалить фото",
     *                     property="file_del",
     *                     type="integer",
     *                     example="0",
     *                 ),
     *             )
     *         )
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

    public function profile(Request $request)
    {
        return $this->update(Auth::user()->id, $request);
    }

    /**
     * @OA\Get(
     *     path="/api/user/by_matrix",
     *     tags={"user"},
     *     summary="Список пользователей по matrixId",
     *     @OA\Parameter(
     *         description="matrixId пользователей",
     *         in="query",
     *         name="matrix_id[]",
     *         @OA\Schema(
     *              type="array",
     *              @OA\Items()
     *         ),
     *     ),
     *     @OA\Response(
     *         response="200",
     *         description="The data"
     *     )
     * )
     */

    public function byMatrixId(Request $request)
    {
        $result = [];
        if ($request->has('matrix_id')) {
            $matrixId = array_diff($request->all()['matrix_id'], array('', NULL, false));
            if (empty($matrixId)) {
                return $result;
            }
            return User::query()->whereIn('matrix_user', $matrixId)->get();
        }
        return $result;
    }

    /**
     * @OA\Get(
     *     path="/api/user/mobile_settings",
     *     tags={"user"},
     *     summary="Просмотр настроек мобильного приложения",
     *     security={
     *         {"bearerAuth": {}}
     *     },
     *     @OA\Response(
     *         response="200",
     *         description="The data"
     *     )
     * )
     */

     public function getMobileSettings(Request $request)
     {
         return Auth::user()->mobile_settings;
     }

    /**
     * @OA\Post(
     *     path="/api/user/mobile_settings",
     *     tags={"user"},
     *     summary="Изменение настроек мобильного приложения",
     *     @OA\RequestBody(
     *         @OA\MediaType(
     *             mediaType="application/json",
     *             @OA\Schema(
     *                 @OA\Property(
     *                     property="sample",
     *                     description="Поле для примера",
     *                     type="string",
     *                     example="test",
     *                 )
     *             )
     *         )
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

    public function setMobileSettings(Request $request)
    {
        $user = Auth::user();
        $user->update(['mobile_settings' => $request->all()]);
        return $user->mobile_settings;
    }
}
