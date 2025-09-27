<?php

namespace App\Services;

use App\Models\Page;
use App\Models\PagesCategory;
use App\Models\PagesParents;
use Illuminate\Support\Facades\Storage;

class ContentService
{
    public function createBreadcrumbs($parent_id): array
    {
        $breadcrumbs = [];

        $breadcrumbs = $this->addBreadcrumb($parent_id, $breadcrumbs);

        return array_reverse($breadcrumbs);
    }

    protected function addBreadcrumb($parent_id, $breadcrumbs)
    {
        if ($parent_id !== 0) {
            $category = PagesCategory::query()->where('id',$parent_id)->first();
            $breadcrumbs[] = [
                'label' => $category->title,
                'path' => '/'.$category->path
            ];
            $breadcrumbs = $this->addBreadcrumb($category->parent_id, $breadcrumbs);
        }
        return $breadcrumbs;
    }

    public function addPathData($category, $pathData)
    {
        if ($category) {
            $pathData[]=$category;

            if ($category->parent_id !== 0) {
                $parent = PagesCategory::where('id', $category->parent_id)->first();
                $pathData = $this->addPathData($parent, $pathData);
            }
        }

        return $pathData;
    }

    public function assignCategories(Page $page)
    {
        $pathData= [];
        if ($page->category_id > 0) {
            $parent = PagesCategory::where('id',$page->category_id)->first();
            $pathData = $this->addPathData($parent, $pathData);
        }
        $nesting = count($pathData) - 1;

        foreach($pathData as $item) {
            PagesParents::query()->firstOrCreate([
                'page_id' => $page->id,
                'category_id' => $item->id,
                'nesting' => $nesting
            ]);
            $nesting--;
        }
    }
}
