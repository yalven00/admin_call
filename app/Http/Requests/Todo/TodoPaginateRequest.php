<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

class TodoPaginateRequest extends FormRequest
{
    /**
     * Determine if the user is authorized to make this request.
     *
     * @return bool
     */
    public function authorize()
    {
        return true;
    }

    /**
     * Get the validation rules that apply to the request.
     *
     * @return array
     */
    public function rules()
    {
        return [
             return [
            'paginate' => 'integer|min:10|max:30',
            'page' => 'integer'

        ];
    }
}
