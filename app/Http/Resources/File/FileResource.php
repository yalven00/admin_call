<?php

namespace App\Http\Resources\File;

use App\Models\File\Attachment;
use Illuminate\Http\Resources\Json\JsonResource;

/**
 * @mixin Attachment
 *
 * @OA\Schema(
 *      schema="FileResource",
 *      title="Вложение",
 *      @OA\Property(
 *          description="ID",
 *          property="id",
 *          type="integer",
 *          example="1"
 *      ),
 * 	    @OA\Property(
 *            property="name",
 *            type="string",
 *            description="Имя файла",
 *            example="2fc5028b364a6559fa893d7f23be3e63a45ff5ab",
 *        ),
 * 	    @OA\Property(
 *            property="original_name",
 *            type="string",
 *            description="Исходное имя файла",
 *            example="Screenshot.png",
 *        ),
 * 	    @OA\Property(
 *            property="extension",
 *            type="string",
 *            description="Расширение",
 *            example="png",
 *        ),
 *     @OA\Property(
 *            property="size",
 *            type="string",
 *            description="Размер",
 *            example="3.88 KB",
 *        ),
 *     @OA\Property(
 *            property="path",
 *            type="string",
 *            description="URL",
 *            example="https://dls.shvetsov.tech/storage/2023/03/20/b8cfc194b0c7fa0b9cca2949b2d3fa49c5690606.png",
 *        ),
 * )
 *
 */
class FileResource extends JsonResource
{

    public static $wrap = null;

    /**
     * Transform the resource into an array.
     *
     * @param \Illuminate\Http\Request $request
     * @return array|\Illuminate\Contracts\Support\Arrayable|\JsonSerializable
     */
    public function toArray($request)
    {
        return [
            'id' => $this->id,
            'name' => $this->name,
            'original_name' => $this->original_name,
            'extension' => $this->extension,
            'size' => byteConvert($this->size),
            'path' => $this->url(),
            'mime' => $this->mime,
        ];
    }

}
