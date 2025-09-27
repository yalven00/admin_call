<?php

namespace App\Http\Resources\Call\Sip;

use Illuminate\Http\Resources\Json\ResourceCollection;

/**
 */
class SipsByMatrixIdsResource extends ResourceCollection
{
    public static $wrap = null;

    /**
     * Transform the resource collection into an array.
     *
     * @param \Illuminate\Http\Request $request
     * @return array
     */
    public function toArray($request)
    {
        $result = [];
        foreach ($this->collection->all() as $userSip) {
            $result[$userSip->matrix_user] = $userSip->getSipNumber();
        }

        return $result;
    }

}
