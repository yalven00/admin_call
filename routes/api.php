<?php

use App\Http\Controllers\Api\AttachmentController;
use \App\Http\Controllers\Api\Calls\SipsController;
use App\Http\Controllers\Api\Tasks\SprintsController;
use App\Http\Controllers\Api\Todos\TodosController;
use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| API Routes
|--------------------------------------------------------------------------
|
| Here is where you can register API routes for your application. These
| routes are loaded by the RouteServiceProvider within a group which
| is assigned the "api" middleware group. Enjoy building your API!
|
*/

Route::prefix('user')->group(function () {
    Route::get('send_code', 'UsersController@sendCode');
    Route::post('check_code', 'UsersController@checkCode');
    Route::get('register', 'UsersController@checkRegister');
    Route::post('register', 'UsersController@register');
    Route::post('restore', 'UsersController@restore');
    Route::get('by_matrix', 'UsersController@byMatrixId');
    Route::get('mobile_settings', 'UsersController@getMobileSettings');
    Route::post('mobile_settings', 'UsersController@setMobileSettings');
});

Route::group(['middleware' => ['auth:api', 'bindings']], function () {
    Route::apiResource('settings', 'SettingsController')->middleware('permission:settings.*');
    Route::apiResource('users', 'UsersController')->middleware('permission:users.*');
    Route::get('users', 'UsersController@index'); 

    Route::post('user/contacts/check_code', 'Users\ContactsController@checkCode');
    Route::apiResource('user/contacts', 'Users\ContactsController');

    Route::put('user/password', 'UsersController@password');
    Route::post('user/profile', 'UsersController@profile');
    Route::put('user/{user}/block', 'UsersController@toggleBlock');
    Route::get('user/find', 'UsersController@find');

    Route::get('roles/list', 'RolesController@list');
    Route::apiResource('roles', 'RolesController')->middleware('permission:roles.*');
    Route::get('user/roles', 'RolesController');

    Route::get('permissions/refresh', 'PermissionsController@refreshPermissions');
    Route::get('permissions/list', 'PermissionsController@list');
    Route::get('permissions', 'PermissionsController');

    Route::get('pages/categories/types', 'PagesCategoriesController@types');
    Route::apiResource('/pages/categories', 'PagesCategoriesController');

    Route::put('pages/order/{page:order}/{newOrder}', 'PagesController@changeOrder');
    Route::put('pages/{page}/visible', 'PagesController@toggleVisible');
    Route::apiResource('pages', 'PagesController')->middleware('permission:pages.*');

    /*Route::prefix('notification')->group(function () {
        Route::get('tables', 'NotificationController@tables');
        Route::get('list', 'NotificationController@index');
        Route::get('room', 'NotificationController@room');
        Route::post('read_messages', 'NotificationController@readMessages');
    });*/

    Route::apiResources([
        'tasks/sprints' => 'Tasks\SprintsController',
        'tasks/tags' => 'Tasks\TagsController',
        'tasks/templates' => 'Tasks\TemplatesController',
        'tasks/checklists' => 'Tasks\CheckListsController',
        'tasks/events' => 'Tasks\EventsController',
        'tasks' => 'Tasks\TasksController',
        'calls' => 'Calls\CallsController',
    ]);

    Route::post('tasks/sprints/{sprint}/finish', [SprintsController::class, 'finish']);

    Route::post('files', [AttachmentController::class, 'upload'])->name('files.upload');
    Route::delete('files/{id}', [AttachmentController::class, 'destroy'])->name('files.destroy');

    Route::post('calls/sips/by-matrix', [SipsController::class, 'showSipsByMatrixIds']);

    Route::post('user/online', 'UsersController@online');

    Route::get('user/{user}', 'UsersController@show');

    Route::get('asterisk/by_matrix/{roomId}', 'Calls\AsteriskController@getSipByMatrix');
    Route::post('asterisk/by_matrix/{roomId}', 'Calls\AsteriskController@setSipByMatrix');
    Route::delete('asterisk/by_matrix/{roomId}', 'Calls\AsteriskController@removeSipByMatrix');
    Route::apiResource('asterisk/rooms_online', 'Calls\AsteriskController');

    Route::apiResource('matrix/tables/users_in_public_rooms', 'Matrix\UsersInPublicRoomsController');

    Route::apiResource('asterisk/tables/ps_aors', 'Asterisk\PsAorsController');
    Route::apiResource('asterisk/tables/ps_auths', 'Asterisk\PsAuthsController');
    Route::apiResource('asterisk/tables/ps_endpoints', 'Asterisk\PsEndpointsController');

});

Route::apiResource('asterisk/participants', 'Asterisk\ParticipantsController');
Route::post('user/import', 'UsersController@import');
Route::get('asterisk/new_room', 'Calls\AsteriskController@newRoom');


Route::prefix('auth')->group(function () {
    Route::post('login', 'AuthController@login');
    Route::get('refresh', 'AuthController@refresh');
    Route::group(['middleware' => 'auth:api'], function () {
        Route::get('user', 'AuthController@user');
        Route::post('logout', 'AuthController@logout');
    });
});

Route::post('doc_gen', 'DocController@gen');

Route::apiResource('todos', 'Todos\TodosController');
Route::post('todos/{$id}', [TodosController::class, 'settodostatus'])->name('todos.settodostatus');
Route::get('search', [TodosController::class, 'search'])->name('todos.search');