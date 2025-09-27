<?php

namespace App\Services;
use Illuminate\Http\Request;
use App\Models\User;
use App\Models\UserCheckcode;
use Illuminate\Support\Facades\Mail;
use App\Mail\Mailer;

class UserService
{
    public function sendCode($contact, $isEmail = true)
    {
        $arCode = str_split(str_repeat('1234567890', 4));
        shuffle($arCode);
        $code = implode('', array_slice($arCode, 0, 4));
        $text = 'На #LOGIN_TYPE# #LOGIN# отправлено #TYPE_EVENT# с кодом' . ' ' . $code;
        if ($isEmail) {
            //send mail
            Mail::to($contact)->send(new Mailer(['subject' => $_SERVER['SERVER_NAME'] . ': код подтверждения', 'message' => 'Код подтверждения: ' . $code]));
            if ($checkcode = UserCheckcode::query()->whereId($contact)->first()) {
                $checkcode->update(['code' => $code]);
            } else {
                $checkcode = UserCheckcode::query()->create(['id' => $contact, 'code' => $code]);
            }
            $text = str_replace(['#LOGIN_TYPE#', '#LOGIN#', '#TYPE_EVENT#'], ['E-mail', $contact, 'письмо'], $text);
        } else {
            //send sms
            if ($checkcode = UserCheckcode::query()->whereId($contact)->first()) {
                $checkcode->update(['code' => $code]);
            } else {
                $checkcode = UserCheckcode::query()->create(['id' => $contact, 'code' => $code]);
            }
            $text = str_replace(['#LOGIN_TYPE#', '#LOGIN#', '#TYPE_EVENT#'], ['телефон', $contact, 'СМС'], $text);
        }
        return $text;
    }

    public function checkCode($contact, $code)
    {
        if ($checkcode = UserCheckcode::query()->whereId($contact)->first()) {
            return $checkcode->code == $code;
        }
        return false;
    } 
}
