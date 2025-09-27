<?php


namespace App\Models\Traits;


trait HasTags
{
    public function setTags($tags)
    {
        $this->tags()->detach();
        foreach ($tags as $tagData) {
            if (is_string($tagData)) {
                $this->tags()->create([
                    'text' => $tagData,
                    'code' => toCode($tagData)
                ]);
            }
            elseif (isset($tagData->id)) {
                $this->tags()->attach($tagData->id);
            }
        }
    }
}
