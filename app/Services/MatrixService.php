<?php

namespace App\Services;
use Illuminate\Http\Request;
use App\Models\User;

class MatrixService
{
    public $apiUrl = '/_matrix/client/r0/';
    public $iddn = 'webApp';

    public $token;

    /**
     * @param string $email
     * @param string $password
     * @return void
     */
    public function checkAuth(string $email, string $password)
    {
        $matrixUser = [];
        $user = User::query()->where('email', $email)->first();
        //if (empty($user->matrix_token))
        {
            $username = 'u' . $user->id;
            $login = $this->login($username, $password);
            if (!empty($login->error)) {
                $registerAvailable = $this->registerAvailable($username);
                if (!empty($registerAvailable->available)) {
                    $register = $this->register($username, $password);
                    if (!empty($register->session)) {
                        $register = $this->register($username, $password, $register->session);
                        $matrixUser = ['matrix_user' => $register->user_id, 'matrix_token' => $register->access_token, 'matrix_device' => $register->device_id];
                    }
                }
            } else {
                $matrixUser = ['matrix_user' => $login->user_id, 'matrix_token' => $login->access_token, 'matrix_device' => $login->device_id];
            }
        }
        if ($matrixUser) {
            $user->update($matrixUser);
            $this->token = $matrixUser['matrix_token'];
            $this->displayname($matrixUser['matrix_user'], $user->name);
        }
        //die();
    }

    public function login($username = '', $password = '')
    {
        return $this->curlRequest('login', [
            'identifier' => [
                'type' => 'm.id.user',
                'user' => $username,
            ],
            'initial_device_display_name' => $this->iddn,
            'password' => $password,
            'type' => 'm.login.password',
        ], 'POST');
    }

    public function registerAvailable($username = '')
    {
        return $this->curlRequest('register/available', ['username' => $username]);
    }

    public function register($username = '', $password = '', $session = '')
    {
        return $this->curlRequest('register', [
            'initial_device_display_name' => $this->iddn,
            'password' => $password,
            'username' => $username,
        ] + (empty($session) ? [] : [
            'auth' => [
                'session' => $session,
                'type' => 'm.login.dummy',
            ],
        ]), 'POST');
    }

    public function displayname($username = '', $displayname = '')
    {
        return $this->curlRequest('profile/' . $username . '/displayname', [
            'displayname' => $displayname,
        ], 'PUT');
    }

    public function curlRequest($url, $data = NULL, $method = 'GET', $headers = [])
    {
        $method = empty($method) ? 'GET' : strtoupper($method);
        try {
            $ch = curl_init();

            curl_setopt($ch, CURLOPT_URL, getenv('MATRIX_BASE_URL') . $this->apiUrl . $url . ($data && $method == 'GET' ? '?' . http_build_query($data) : ''));
            curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
            curl_setopt($ch, CURLOPT_TIMEOUT, 60);
            curl_setopt($ch, CURLOPT_SSL_VERIFYPEER, false);

            if (!empty($data) && $method != 'GET') {
                curl_setopt($ch, CURLOPT_POSTFIELDS, json_encode($data));
            }

            $headers = array_merge($headers, array_merge(['Content-Type: application/json; charset=utf-8'], (!empty($this->token) ? ["Authorization: Bearer " . $this->token] : [])));

            if (!empty($headers)) {
                curl_setopt($ch, CURLOPT_HTTPHEADER, $headers);
                curl_setopt($ch, CURLOPT_CUSTOMREQUEST, $method);
            }

            $response = curl_exec($ch);

            if (curl_error($ch)) {
                trigger_error('Curl Error:' . curl_error($ch));
            }

            curl_close($ch);

            $result = json_decode($response);
        } catch (\Exception $e) {
            $result = new \stdClass;
            $result->error = $e->getMessage();
        }
        /*echo '<pre>';
        print_r($url);
        print_r($data);
        print_r($result);
        echo '</pre>';*/

        return $result;
    }
}
