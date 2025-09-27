<?php

namespace App\Http\Requests\User;

use Illuminate\Foundation\Http\FormRequest;
use Illuminate\Support\Arr;


class ResourceIndexRequest extends FormRequest
{
    /**
     * Get the validation rules that apply to the request.
     *
     * @return array
     */
    public function rules()
    {
        return [
            'page' => 'nullable|numeric|min:0',
            'perPage' => 'nullable|numeric|min:0|max:100',
            'sortBy' => 'nullable|array',
            'sortDesc' => 'nullable|array',
            'filter' => [
                'nullable',
                'array',
            ],
            'filter.sip' => [
                'string',
                'max:20',
            ],
            'filter.mu' => [ // matrix_user
                'string',
            ],
        ];
    }

    public function getSorts(): array
    {
        $result = [];
        if ($this->has('sortBy')) {
            $sortDesc = $this->get('sortDesc');
            foreach ($this->get('sortBy') as $index => $sortBy) {
                $result[$sortBy] = Arr::get($sortDesc, $index) === 'true' ? 'desc' : 'asc';
            }
        }
        return $result;
    }
}
