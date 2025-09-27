<?php

namespace App\Models;

use App\Models\Traits\Replaceable;
use Cache;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Arr;

class Settings extends Model
{
    use Replaceable;

    protected $primaryKey = 'key';
    public $timestamps = false;
    public $fillable = ['key', 'value'];
    protected $guarded = [''];
    public $incrementing = false;

    public static $keys = [
        'all_emails' => [
            'type' => 'json',
            'default' => []
        ],
    ];

    public static function getValue($key)
    {
        if (!isset(self::$keys[$key])){
            throw new \Exception('Unknown settings key '. $key);
        }
        return Cache::tags('settings')->rememberForever($key, function () use ($key){
            if ($setting = self::query()->find($key)){
                $value = $setting->value;
                if (self::$keys[$key]['type'] == 'json') {
                    $value = json_decode($value, true);
                }
                if (self::$keys[$key]['type'] == 'boolean') {
                    $value = $value === '1';
                }
                return $value;
            }
            elseif (isset(self::$keys[$key]['default'])) {
                return self::$keys[$key]['default'];
            }
            return null;
        });
    }

    public static function setSetting($key, $value)
    {
        if (!isset(self::$keys[$key])){
            throw new \Exception('Unknown settings key '. $key);
        }
        if (self::$keys[$key]['type'] == 'json') {
            $value = json_encode($value);
        }
        Settings::replace(['key' => $key, 'value' => $value]);
        Cache::tags('settings')->forget($key);
    }

    public static function getType($key)
    {
        return Arr::get(self::$keys, $key . '.type');
    }
}
