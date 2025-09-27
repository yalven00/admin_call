<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Image;
use App\Models\Page;
use App\Models\PagesCategory;
use App\Models\PagesParents;
use App\Services\ContentService;
use Auth;
use DB;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;
use Illuminate\Validation\Rule;
use Spatie\Permission\Models\Role;

class PagesController extends Controller
{
    public function index(Request $request)
    {
        return Page::query()
            ->with('roles')
            ->select(['id', 'title', 'visible', 'created_at', 'updated_at', 'order'])
            ->where('category_id', $request->get('category', 0))
            ->orderBy('order', 'desc')
            ->paginate($request->get('perPage', 10));
    }

    public function store(Request $request)
    {
        $this->validatePage($request);

        $code = $request->post('code');
        $page = Page::query()->create([
            'title' => $request->post('title'),
            'code' => empty($code) ? toCode($request->post('title')) : $code,
            'preview_text' => $request->post('preview_text')!== 'null' ? $request->post('preview_text') : NULL,
            'content' => $request->post('content')!== 'null' ? $request->post('content') : NULL,
            'category_id' => $request->get('category', 0),
            'created_by' => Auth::user()->id,
        ]);
        $this->additionalData($request, $page);

        $roles = Role::findMany(json_decode($request->get('roles')));
        $page->syncRoles($roles);

        return $page;
    }

    public function show($id)
    {
        return Page::query()
            ->with('image','roles')
            ->findOrFail($id)
            ->toJson();
    }

    public function update(Request $request, Page $page)
    {
        $this->validatePage($request);

        $page->update([
            'title' => $request->post('title'),
            'code' => $request->post('code'),
            'preview_text' => $request->post('preview_text')!== 'null' ? $request->post('preview_text') : NULL,
            'content' => $request->post('content')!== 'null' ? $request->post('content') : NULL,
            'updated_by' => Auth::user()->id,
        ]);
        $this->additionalData($request, $page);

        $roles = Role::findMany(json_decode($request->get('roles')));
        $page->syncRoles($roles);

        return $page;
    }

    public function destroy(Page $page)
    {
        $page->delete();
        if ($page->image_id){
            Image::query()->find($page->image_id)->delete();
        }
    }

    public function toggleVisible(Page $page)
    {
        $page->update(['visible' => $page->visible ? 0 : 1]);
    }

    public function changeOrder(Page $page, $newOrder)
    {
        $page->changeOrder($newOrder);
    }

    protected function additionalData(Request $request, Page $page)
    {
        $page->updateImage($request);

        $parent = PagesCategory::where('id',$page->category_id)->first();
        $page->update([
            'path' => $parent ? $parent->path.'/'.$page->code : $page->code
        ]);

        $contentService = resolve(ContentService::class);
        $contentService->assignCategories($page);
    }

    protected function validatePage(Request $request)
    {
        $validationRules = [
            'title' => 'required|string',
            'preview_text' => 'nullable|string',
            'content' => 'nullable|string',
            'previewFile' => 'nullable|file',
            'code' => Rule::unique('pages')->ignore($request->get('id', 0),'id')->where(function ($query) use ($request){
                return $query->where('category_id', $request->get('category', 0));
            })
        ];
        $this->validate($request, $validationRules);
    }


    public function list(Request $request)
    {
        $result = [];

        $isAdmin = in_array('pages.*', Auth::user()->getAllPermissions()->pluck('name')->toArray());
        
        $userRoles = [];
        foreach (Auth::user()->roles->toArray() as $role) {
            $userRoles[$role['id']] = $role;
        }

        $checkRole = $isAdmin || PagesCategoriesController::checkRole($request->get('category', 0), array_keys($userRoles));

        if ($checkRole) {
            $pages = Page::query()
                ->with('roles', 'image')
                ->select(['id', 'title', 'content', 'visible', 'created_at', 'updated_at', 'order'])
                ->where('category_id', $request->get('category', 0))
                ->orderBy('order', 'desc')
                ->get()->toArray();
            foreach ($pages as $page) {
                if (empty($page['roles'])) {
                    $result[] = $page;
                } else {
                    $checkRole = $isAdmin;
                    foreach ($page['roles'] as $role) {
                        if (!empty($userRoles[$role['id']])) {
                            $checkRole = true;
                            break;
                        }
                    }
                    if ($checkRole) {
                        $result[] = $page;
                    }
                }
            }
        }
        
        return $result;
    }

    public function item(Request $request)
    {
        $result = [];

        $isAdmin = in_array('pages.*', Auth::user()->getAllPermissions()->pluck('name')->toArray());
        
        $userRoles = [];
        foreach (Auth::user()->roles->toArray() as $role) {
            $userRoles[$role['id']] = $role;
        }

        $page = Page::query()
            ->with('image','roles')
            //->select(['id', 'title', 'content', 'visible', 'created_at', 'updated_at', 'order', 'category_id'])
            ->where('id', $request->get('page', 0))
            ->first()->toArray();

        if (empty($page)) {
            return $result;
        }
        
        $checkRole = $isAdmin || empty($page['roles']);
        if (!$checkRole) {
            foreach ($page['roles'] as $role) {
                if (!empty($userRoles[$role['id']])) {
                    $checkRole = true;
                    break;
                }
            }
        }

        if ($checkRole) {
            $checkRole = $isAdmin || PagesCategoriesController::checkRole($page['category_id'], array_keys($userRoles));
        }

        if ($checkRole) {
            $result = $page;
        }
        
        return $result;
    }
}
