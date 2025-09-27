<?php

namespace App\Http\Controllers\Api;


use App\Http\Controllers\Controller;
use Illuminate\Http\Request;

class DocController extends Controller
{
    /**
     * @OA\Post(
     *     path="/api/doc_gen",
     *     summary="Генерация описания для документации",
     *     tags={"doc_gen"},
     *     security={
     *         {"bearerAuth": {}}
     *     },
     *     @OA\RequestBody(
     *         @OA\MediaType(
     *             mediaType="application/json",
     *             @OA\Schema(
     *                 type="object",
     *             )
     *         )
     *     ),
     *     @OA\Response(
     *         response=200,
     *         description="OK",
     *     )
     * )
     */
    public function gen(Request $request)
    {
        return $this->view($request->all());
    }

    public function view($data, $schema = 'main')
    {
        $result = '';
        $props = '';
        $type = null;
        if (is_array($data) && !empty($data) && isset($data[0])) {
            $type = 'array';
            $data = $data[0];
        }
        if (is_array($data)) {
            foreach ($data as $schm => $item) {
                if (is_array($item)) {
                    $type = $schm;
                    $result .= '
' . $this->view($item, $schm);
                }
                $props .= '
 *     @OA\Property(
 *          description="' . $schm . '",
 *          property="' . $schm . '",' . 
                (is_array($item) 
                ? '
 *          type="array",
 *          @OA\Items(ref="#/components/schemas/' . ucfirst($schm) . '")'
                : '
 *          type="' . (is_int($item) ? 'int' : 'string') . '",
 *          example="' . $item . '"') . '
 *     ),';
            }
        }
        $result .= '
/**
 * @OA\Schema(
 *     schema="' . ucfirst($schema) . '",
 *     title="' . ucfirst($schema) . '", ' . $props . '
 * )
 */';
        return $result;
    }
}
