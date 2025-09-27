<?php

namespace App\Http\Controllers\Api;

use App\Cache\PagesCategoriesCacheStrategy;
use App\Http\Controllers\Controller;
use App\Models\Image;
use App\Models\MetaData;
use App\Models\Page;
use App\Models\PagesCategory;
use App\Models\PagesParents;
use App\Services\ContentService;
use Auth;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Http\File;
use Illuminate\Support\Facades\Storage;
use Illuminate\Validation\Rule;
use Spatie\Permission\Models\Role;

class PagesCategoriesController extends Controller
{
    public function index(Request $request)
    {
        return PagesCategory::query()
            ->with('roles')
            ->where('parent_id', $request->get('category', 0))
            ->paginate(20);
    }

    public function store(Request $request)
    {
        $this->validateCategory($request);

        $code = $request->post('code');

        $category = PagesCategory::query()->create([
            'parent_id' => $request->get('category', 0),
            'title' => $request->post('title'),
            'code' => empty($code) ? toCode($request->post('title')) : $code,
            'created_by' => Auth::user()->id,
        ]);
        $this->additionalData($request, $category);

        $roles = Role::findMany(json_decode($request->get('roles')));
        $category->syncRoles($roles);

        return $category;
    }

    public function show($id)
    {
        return PagesCategory::query()->with('image','roles')->findOrFail($id);
    }

    public function update(Request $request, PagesCategory $category)
    {
        $this->validateCategory($request);

        $category->update([
            'title' => $request->post('title'),
            'updated_by' => Auth::user()->id,
            'code' => $request->post('code'),
        ]);
        $this->additionalData($request, $category);

        $roles = Role::findMany(json_decode($request->get('roles')));
        $category->syncRoles($roles);

        return $category;
    }

    public function destroy(PagesCategory $category)
    {
        $category->delete();
        PagesCategory::query()->where('parent_id', $category->id)->delete();
        Page::query()->where('category_id', $category->id)->delete();
        if ($category->image_id){
            Image::query()->find($category->image_id)->delete();
        }
    }

    protected function additionalData(Request $request, PagesCategory $category)
    {
        if ($request->has('template_type_value')) {
            $templateType = array_search($request->post('template_type_value'), PagesCategory::$templateTypeMap);
            $category->update([
                'template_type' => $templateType,
            ]);
        }

        $category->updateImage($request);

        //$this->assignParentCategories($category);
    }

    protected function validateCategory(Request $request)
    {
        $validationRules = [
            'parent_id' => 'nullable|integer',
            //'code' => 'required|string|unique:pages_categories',
            'code' => Rule::unique('pages_categories')->ignore($request->get('id', 0),'id')->where(function ($query) use ($request){
                return $query->where('parent_id', $request->get('category', 0));
            }),
            'title' => 'required|string',
        ];
        $validationMessages = [
            'code.unique' => "Категория с таким строковым ключом уже есть",
        ];
        $this->validate($request, $validationRules, $validationMessages);
    }

    public function types()
    {
        return PagesCategory::$templateTypeMap;
    }

    public function getPath($categoryId = 0)
    {
        $result = [];
        if ($categoryId) {
            while (!empty($categoryId)) {
                if ($query = PagesCategory::query()->whereId($categoryId)->with('roles')->first()) {
                    $category = $query->toArray();
                    $categoryId = $category['parent_id'];
                    $result[] = $category;
                } else {
                    $categoryId = 0;
                }
            }
        }
        return $result;
    }

    public function getRoles($categoryId = 0)
    {
        $result = [['id' => 0, 'name' => 'all']];
        $path = self::getPath($categoryId);
        if (!empty($path)) {
            foreach ($path as $category) {
                $roles = [];
                foreach ($category['roles'] as $role) {
                    $roles[$role['id']] = ['id' => $role['id'], 'name' => $role['name']];
                }
                if (!empty($roles)) {
                    if (!empty($result[0])) {
                        $result = $roles;
                    } else {
                        foreach ($result as $role) {
                            if (empty($roles[$role['id']])) {
                                unset($result[$role['id']]);
                            }
                        }
                    }
                }
            }
        }
        return $result;
    }

    public function checkRole($categoryId = 0, $roleId)
    {
        $categoryRoles = self::getRoles($categoryId);
        if (!empty($categoryRoles[0])) {
            return true;
        }
        $checkRole = false;
        if (!is_array($roleId)) {
            $roleId = [$roleId];
        }
        foreach ($roleId as $rid) {
            if (!empty($categoryRoles[$rid])) {
                $checkRole = true;
                break;
            }
        }
        return $checkRole;
    }

    public function tree(Request $request)
    {
        $isAdmin = in_array('pages.*', Auth::user()->getAllPermissions()->pluck('name')->toArray());
        $userRoles = [];
        foreach (Auth::user()->roles->toArray() as $role) {
            $userRoles[$role['id']] = $role;
        }

        $categories = [];
        $query = PagesCategory::query()
            ->with('roles')
            ->get();

        foreach (collect($query) as $item) {
            $category = $item->toArray();
            $categories[$category['id']] = $category;
        }
        
        $depthLevel = [];

        foreach ($categories as &$category) {
            if (empty($category['parent_id'])) {
                $depthLevel[$category['id']] = 0;
            } else {
                $depthLevel[$category['id']] = $depthLevel[$category['parent_id']] + 1;
            }
            //$category['depth_level'] = $depthLevel[$category['id']];
        }

        arsort($depthLevel, SORT_NUMERIC);

        foreach ($depthLevel as $catId => $dl) {
            
            $checkRole = $isAdmin || empty($categories[$catId]['roles']);
            if (!$checkRole) {
                foreach ($categories[$catId]['roles'] as $role) {
                    if (!empty($userRoles[$role['id']])) {
                        $checkRole = true;
                        break;
                    }
                }
            }
            if (!$checkRole) {
                unset($categories[$catId]);
                continue;
            }

            if (!empty($categories[$catId]['parent_id'])) {
                $categories[$categories[$catId]['parent_id']]['childrens'][$categories[$catId]['id']] = $categories[$catId];
                unset($categories[$catId]);
            }
            
        }

        return $categories;
    }
}
