<?php

namespace App\Http\Controllers\Api\Calls;

use App\Http\Controllers\Controller;
use App\Http\Requests\Sip\SipsByMatrixIdsRequest;
use App\Http\Resources\Call\Sip\SipsByMatrixIdsResource;
use App\Services\Calls\Sip\SipService;

class SipsController extends Controller
{
    public function showSipsByMatrixIds(SipsByMatrixIdsRequest $request)
    {
        $data = $request->validated();
        $result = (new SipService())->searchSipByMatrixIds($data['id']);
        return SipsByMatrixIdsResource::make($result);
    }
}
