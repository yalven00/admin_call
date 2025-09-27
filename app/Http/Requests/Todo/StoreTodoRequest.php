<?php


namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;


/**
 * Class StoreRequest
 * @package App\Http\Requests\Todo
 */

class StoreTodoRequest extends FormRequest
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
            
            "title" => "required|string|min:5|max:255",
            "priority" => "required",
            "status" => "required",
            "description" => "required|string|min:15|max:350",
            "start_period" => "required|date",  
            "end_at" => "required|date",  


        ];
    }
}
