<?php


namespace App\Models\Traits;


use Illuminate\Database\Eloquent\Model;
use DB;

trait Sortable
{
    public function changeOrder($newOrder)
    {
        /** @var Model $model */
        $model = new static();
        $oldOrder = $this->order;
        if ($oldOrder && $newOrder && $oldOrder != $newOrder){
            if ($newOrder > $oldOrder){
                $model::query()
                    ->where('order', '>', $oldOrder)
                    ->where('order', '<=', $newOrder)
                    ->update(['order' => DB::raw('`order` - 1')]);
            }
            else{
                $model::query()
                    ->where('order', '<', $oldOrder)
                    ->where('order', '>=', $newOrder)
                    ->update(['order' => DB::raw('`order` + 1')]);
            }
            $this->update(['order' => $newOrder]);
        }
    }

    public static function boot()
    {
        parent::boot();

        self::created(function($model){
            $model->update(['order' => $model->id]);
        });
    }


}
