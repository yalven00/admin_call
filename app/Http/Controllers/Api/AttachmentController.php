<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Http\Resources\File\FileResource;
use App\Models\File\Attachment;
use App\Models\File\File;
use Illuminate\Contracts\Container\BindingResolutionException;
use Illuminate\Http\Request;
use Illuminate\Http\UploadedFile;

/**
 * Class AttachmentController.
 */
class AttachmentController extends Controller
{
    /**
     * @var Attachment
     */
    protected $attachment;

    /**
     * AttachmentController constructor.
     */
    public function __construct()
    {
        $this->attachment = new Attachment();
    }

    /**
     * @OA\Post(
     *     tags={"files"},
     *     description="Загрузка файлов",
     *     path="/api/files",
     *     security={
     *         {"bearerAuth": {}}
     *     },
     *     @OA\RequestBody(
     *         @OA\MediaType(
     *             mediaType="multipart/form-data",
     *             @OA\Schema(
     *                 type="object",
     *                 @OA\Property(
     *                     description="file to upload",
     *                     property="files[]",
     *                     type="array",
     *                     @OA\Items(
     *                         type="string",
     *                         format="binary",
     *                     ),
     *                 )
     *             )
     *         )
     *     ),
     *     @OA\Response(
     *         response=200,
     *         description="Successful operation",
     *         @OA\JsonContent(
     *             type="array",
     *             @OA\Items(ref="#/components/schemas/FileResource")
     *         )
     *     ),
     *     @OA\Response(
     *         response=401,
     *         description="Unauthenticated",
     *     ),
     *     @OA\Response(
     *         response=403,
     *         description="Forbidden"
     *     )
     * )
     *
     */
    public function upload(Request $request)
    {
        $attachment = collect($request->allFiles())
            ->flatten()
            ->map(function (UploadedFile $file) use ($request) {
                return $this->createModel($file, $request);
            });

        return $attachment->count() > 1 ?
            FileResource::collection($attachment) :
            FileResource::make($attachment->first());
    }

    /**
     * @param Request $request
     */
    public function sort(Request $request): void
    {
        collect($request->get('files', []))
            ->each(function ($sort, $id) {
                $attachment = $this->attachment->find($id);
                $attachment->sort = $sort;
                $attachment->save();
            });
    }

    /**
     * Delete files.
     *
     * @param string $id
     * @param Request $request
     *
     * @OA\Delete(
     *     path="/api/files/{id}",
     *     summary="Удаление файла",
     *     tags={"files"},
     *     @OA\Parameter(
     *         description="ID файла",
     *         in="path",
     *         name="id",
     *         required=true,
     *         @OA\Schema(type="integer"),
     *         @OA\Examples(example="integer", value="2", summary="-")
     *     ),
     *     security={
     *         {"bearerAuth": {}}
     *     },
     *     @OA\Response(
     *         response=200,
     *         description="OK",
     *     )
     * )
     */
    public function destroy(string $id, Request $request): void
    {
        // check rule delete
        $storage = $request->get('storage', 'public');
        $this->attachment->findOrFail($id)->delete($storage);
    }

    /**
     * @param string $id
     * @param Request $request
     * @return FileResource
     */
    public function update(string $id, Request $request)
    {
        $attachment = $this->attachment
            ->findOrFail($id)
            ->fill($request->all());

        $attachment->save();

        return FileResource::make($attachment);
    }

    /**
     * @param UploadedFile $file
     * @param Request $request
     *
     * @return mixed
     * @throws BindingResolutionException
     *
     */
    private function createModel(UploadedFile $file, Request $request)
    {
        $model = resolve(File::class, [
            'file' => $file,
            'disk' => $request->get('storage'),
            'group' => $request->get('group'),
        ])->load();

        $model->url = $model->url();

        return $model;
    }
}
