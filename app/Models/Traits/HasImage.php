<?php

namespace App\Models\Traits;


use App\Models\Image;
use Illuminate\Http\Request;
use Illuminate\Support\Str;
use Storage;
use Illuminate\Http\UploadedFile;
use Illuminate\Http\File;

trait HasImage
{
    /**
     * @param File|UploadedFile $file
     * @param string $attribute
     */
    public function saveImage($file, $attribute = 'image_id')
    {
        $nameParts = pathinfo($file instanceof UploadedFile ? $file->getClientOriginalName() : $file->path());
        $originalName = Str::of($nameParts['filename'])->slug('-').".".$nameParts['extension'];

        $id = $this->{$this->primaryKey};
        $savePath = "/{$this->imagePath}/" . implode('/', str_split(dechex($id), 2));

        if ($attribute === 'mobile_image_id') {
            $savePath .= '/mobile';
        }

        $oldImageId = $this->{$attribute};
        if ($oldImageId){
            try {
                Image::query()->find($oldImageId)->delete();
            } catch (\Exception $e) {}
        }

        $path = Storage::disk('public')->putFileAs($savePath, $file,  $originalName);

        $image = Image::query()->create([
            'path' => $path,
            'original_name' => $originalName,
            'size' => $file->getSize()
        ]);


        $this->{$attribute} = $image->id;
        $this->save();
    }

    public function setImageAlt($alt = '', $attribute = 'image_id') {
        $image = Image::query()->find($this->{$attribute});
        if ($image) {
            $image->update([
                'alt' => $alt,
            ]);
        }
    }

    public function updateImage(Request $request, $fieldPrefix = 'image', $attribute = 'image_id') {
        if (!$request->hasFile($fieldPrefix.'_file') && !$request->get($fieldPrefix.'_path')){
            $image = Image::query()->find($this->{$attribute});
            if ($image) {
                $image->delete();
            }
            $this->{$attribute} = NULL;
            $this->save();
        }else {
            if ($request->hasFile($fieldPrefix.'_file')) {
                $this->saveImage($request->file($fieldPrefix.'_file'), $attribute);
            }
            $this->setImageAlt($request->get($fieldPrefix.'_alt'), $attribute);
        }
    }
}
