<?php

namespace App\Http\Requests\Sip;

use App\Http\Requests\ApiRequest;
use App\Services\Calls\Sip\SipService;

/**
 * Class SipsByMatrixIdsRequest
 * @package App\Http\Requests\Sip
 */
class SipsByMatrixIdsRequest extends ApiRequest
{
    /**
     * Get the validation rules that apply to the request.
     *
     * @return array
     */
    public function rules()
    {
        return [
            'id' => [
                'required',
                'array',
                'max:' . SipService::MAX_MATRIX_IDS,

            ],
            'id.*' => [
                'required',
                'string',
                'max:55',
            ],
        ];
    }
}
