<?php

namespace App\Models\File;

use App\Models\File\Engines\Generator;
use Illuminate\Contracts\Filesystem\Filesystem;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Http\UploadedFile;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Str;

/**
* Class File.
* @OA\Schema(
*     schema="File",
*     title="Файл",
*     @OA\Property(
*          description="ID",
*          property="id",
*          type="integer",
*          example="1"
*     ),
*     @OA\Property(
*          description="Имя файлы без расширения",
*          property="name",
*          type="string",
*          example="42110b7c21c4c0f0e1fc9bcb98383ae4ed4cfd69"
*     ),
*     @OA\Property(
*          description="Оригинальное имя файла",
*          property="original_name",
*          type="string",
*          example="Снимок экрана 2022-12-01 в 14.50.35.png1"
*     ),
*     @OA\Property(
*          description="Mime-тип файла",
*          property="mime",
*          type="string",
*          example="image/png"
*     ),
*     @OA\Property(
*          description="Расширение файла",
*          property="extension",
*          type="string",
*          example="png"
*     ),
*     @OA\Property(
*          description="Размер файла",
*          property="size",
*          type="integer",
*          example="898124"
*     ),
*     @OA\Property(
*          description="Сортировка",
*          property="sort",
*          type="integer",
*          example="0"
*     ),
*     @OA\Property(
*          description="Путь к файлу",
*          property="path",
*          type="string",
*          example="2022/12/02/"
*     ),
*     @OA\Property(
*          description="Описание",
*          property="description",
*          type="string",
*          example=""
*     ),
*     @OA\Property(
*          description="Текст заменяющий файл",
*          property="alt",
*          type="string",
*          example=""
*     ),
*     @OA\Property(
*          description="Hash",
*          property="hash",
*          type="string",
*          example="b3a5acd47e231fc2f6ac38a9ffc8fde2e63fee1a"
*     ),
*     @OA\Property(
*          description="Где хранится (по-умолчанию public)",
*          property="disk",
*          type="string",
*          example="public"
*     ),
*     @OA\Property(
*          description="ID пользователя",
*          property="user_id",
*          type="integer",
*          example="1"
*     ),
*     @OA\Property(
*          description="Группа",
*          property="group",
*          type="string",
*          example=""
*     ),
*     @OA\Property(
*          description="Дата/время создания",
*          property="created_at",
*          type="DateTime",
*          example="2022-12-02T12:19:38.000000Z"
*     ),
*     @OA\Property(
*          description="Дата/время изменения",
*          property="updated_at",
*          type="DateTime",
*          example="2022-12-02T12:19:38.000000Z"
*     ),
*     @OA\Property(
*          description="Дата/время пометки на удаление",
*          property="deleted_at",
*          type="DateTime",
*          example=""
*     ),
*     @OA\Property(
*          description="Ссылка на файл",
*          property="url",
*          type="string",
*          example="https://dls.shvetsov.tech/storage/2022/12/02/42110b7c21c4c0f0e1fc9bcb98383ae4ed4cfd69.png"
*     ),
*     @OA\Property(
*          description="Относительная ссылка на файл",
*          property="relativeUrl",
*          type="string",
*          example="/storage/2022/12/02/42110b7c21c4c0f0e1fc9bcb98383ae4ed4cfd69.png"
*     ),
* )
*/
class File
{
    /**
     * @var UploadedFile
     */
    protected $file;

    /**
     * @var Filesystem
     */
    protected $storage;

    /**
     * @var string
     */
    protected $disk;

    /**
     * @var string|null
     */
    protected $group;

    /**
     * @var Engine
     */
    protected $engine;

    /**
     * @var bool
     */
    protected $duplicate = false;

    /**
     * File constructor.
     *
     * @param UploadedFile $file
     * @param string|null  $disk
     * @param string|null  $group
     */
    public function __construct(UploadedFile $file, string $disk = null, string $group = null)
    {
        abort_if($file->getSize() === false, 415, 'File failed to load.');

        $this->file = $file;
        $this->disk = $disk ?? config('attachment.disk', 'public');
        $this->storage = Storage::disk($this->disk);
        $this->engine = new Generator($file);
        $this->group = $group;
    }

    /**
     * @throws \League\Flysystem\FilesystemException
     *
     * @return Model|Attachment
     */
    public function load(): Model
    {
        $attachment = $this->getMatchesHash();

        if ($attachment === null) {
            return $this->save();
        }

        $attachment = $attachment->replicate()->fill([
            'original_name' => $this->file->getClientOriginalName(),
            'sort'          => 0,
            'user_id'       => Auth::id(),
            'group'         => $this->group,
        ]);

        $attachment->save();

        return $attachment;
    }

    /**
     * @param bool $status
     *
     * @return File
     */
    public function allowDuplicates(bool $status = true): self
    {
        $this->duplicate = $status;

        return $this;
    }

    /**
     * @return Attachment|null
     */
    private function getMatchesHash()
    {
        if ($this->duplicate) {
            return null;
        }

        return Attachment::where('hash', $this->engine->hash())
            ->where('disk', $this->disk)
            ->first();
    }

    /**
     * @return Model|Attachment
     */
    private function save(): Model
    {
        $this->storage->putFileAs($this->engine->path(), $this->file, $this->engine->fullName(), [
            'mime_type' => $this->engine->mime(),
        ]);

        $attachment = Attachment::create([
            'name'          => $this->engine->name(),
            'mime'          => $this->engine->mime(),
            'hash'          => $this->engine->hash(),
            'extension'     => $this->engine->extension(),
            'original_name' => $this->file->getClientOriginalName(),
            'size'          => $this->file->getSize(),
            'path'          => Str::finish($this->engine->path(), '/'),
            'disk'          => $this->disk,
            'group'         => $this->group,
            'user_id'       => Auth::id(),
        ]);

        return $attachment;
    }

    /**
     * set a custom Path
     *
     * @return File
     */
    public function path(?string $path = null)
    {
        $this->engine->setPath($path);

        return $this;
    }
}
