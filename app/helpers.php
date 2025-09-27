<?php

/**
 * @return bool
 */
function isProduction(): bool
{
    return config('app.env') === 'production';
}

/**
 * @return bool
 */
function isLocal(): bool
{
    return config('app.env') === 'local';
}

function byteConvert($bytes): string
{
    if ($bytes === 0){
        return '0.00 B';
    }

    $s = ['B', 'KB', 'MB', 'GB', 'TB', 'PB'];
    $e = floor(log($bytes, 1024));

    return round($bytes/ (1024 ** $e), 2).' '.$s[$e];
}

function toCode($str, $delimiter = '-')
{
    $alf = [
        'а' => 'a',   'б' => 'b',   'в' => 'v',
        'г' => 'g',   'д' => 'd',   'е' => 'e',
        'ё' => 'e',   'ж' => 'zh',  'з' => 'z',
        'и' => 'i',   'й' => 'y',   'к' => 'k',
        'л' => 'l',   'м' => 'm',   'н' => 'n',
        'о' => 'o',   'п' => 'p',   'р' => 'r',
        'с' => 's',   'т' => 't',   'у' => 'u',
        'ф' => 'f',   'х' => 'h',   'ц' => 'c',
        'ч' => 'ch',  'ш' => 'sh',  'щ' => 'sch',
        'ь' => '',    'ы' => 'y',   'ъ' => '',
        'э' => 'e',   'ю' => 'yu',  'я' => 'ya',

        'А' => 'A',   'Б' => 'B',   'В' => 'V',
        'Г' => 'G',   'Д' => 'D',   'Е' => 'E',
        'Ё' => 'E',   'Ж' => 'Zh',  'З' => 'Z',
        'И' => 'I',   'Й' => 'Y',   'К' => 'K',
        'Л' => 'L',   'М' => 'M',   'Н' => 'N',
        'О' => 'O',   'П' => 'P',   'Р' => 'R',
        'С' => 'S',   'Т' => 'T',   'У' => 'U',
        'Ф' => 'F',   'Х' => 'H',   'Ц' => 'C',
        'Ч' => 'Ch',  'Ш' => 'Sh',  'Щ' => 'Sch',
        'Ь' => '',    'Ы' => 'Y',   'Ъ' => '',
        'Э' => 'E',   'Ю' => 'Yu',  'Я' => 'Ya',
    ];
    $str = strtr($str, $alf);
    $str = mb_strtolower($str);
    $str = mb_ereg_replace('[^-0-9a-z]', $delimiter, $str);
    $str = mb_ereg_replace('[-]+', $delimiter, $str);
    $str = trim($str, $delimiter);
    return $str;
}

class Time {
    public $m;
    public $h;

    public function __construct($h, $m)
    {
        $this->m = (int)$m;
        $this->h = (int)$h;
    }

    public static function parse(string $timeStr)
    {
        $res = explode(':', $timeStr);
        return sizeof($res) === 2 ? new static($res[0], $res[1]) : false;
    }

    public function earlier(Time $time)
    {
        return $this->h < $time->h || $this->h == $time->h && $this->m <= $time->m;
    }

    public function later(Time $time)
    {
        return $this->h > $time->h || $this->h == $time->h && $this->m >= $time->m;
    }
}

function checkTimeIsWorking($timeStr, $workTimeStr, $dinnerTimeStr)
{
    $time = Time::parse($timeStr);
    $workTime = explode('-', $workTimeStr);
    if ($time && sizeof($workTime) === 2) {
        $workStart = Time::parse($workTime[0]);
        $workEnd = Time::parse($workTime[1]);
        if ($workStart && $workEnd && $time->later($workStart) && $time->earlier($workEnd)) {
            $dinnerTime = explode('-', $dinnerTimeStr);
            $dinnerStart = Time::parse($dinnerTime[0]);
            $dinnerEnd = Time::parse($dinnerTime[1]);
            if ($dinnerStart && $dinnerEnd) {
                return $time->earlier($dinnerStart) || $time->later($dinnerEnd);
            }
            else {
                return true;
            }
        }
    }
    return false;
}

function makeCollectionHash($collection)
{
    $hashStr = '';
    foreach ($collection as $item) {
        $hashStr .= $item->id . $item->account_id;
    }
    return md5($hashStr);
}

function createTmpTable($tableName, \Illuminate\Database\Query\Builder $builder, $indexes = [])
{
    static $createdTables = [];
    if (!in_array($tableName, $createdTables)) {
        $createdTables[] = $tableName;
    }
    else {
        return true;
    }

    $sqlRaw = "CREATE TEMPORARY TABLE $tableName ";

    if (sizeof($indexes)) {
        $sqlRaw .= '(INDEX(' . implode(',', $indexes) . '))';
    }

    return DB::statement(
        DB::raw("$sqlRaw ENGINE=MEMORY AS ({$builder->toSql()});"),
        $builder->getBindings()
    );
}

function saveFile($file, $dir = 'upload')
{
    try {
        $nameParts = pathinfo($file->getClientOriginalName());
        $path = Storage::disk('public')->putFileAs('/' . $dir . '/' . md5(time() + rand()), $file, $nameParts['basename']);

        $phpMime = $file->getClientMimeType();
        $mime = explode('/', $phpMime);
        if (strlen($mime[1]) > 4) {
            $mime[1] = pathinfo($path, PATHINFO_EXTENSION);
        }

        $apiImgPath = \App\Models\Image::API_IMG_PATH;

        return [
            'src' => $apiImgPath . $path,
            'name' => $nameParts['basename'],
            'format' => $mime[0],
            'extension' => $mime[1],
            'mime' => $phpMime,
            'size' => filesize($_SERVER['DOCUMENT_ROOT'] . $apiImgPath . $path),
        ];
    } catch (\Exception $e) {
    }
    return false;
}

function deleteFile($path, $dir = 'upload')
{
    try {
        Storage::disk('public')->delete($path);
    } catch (\Exception $e) {
    }
    return false;
}

function validateData(array $data, array $rules, array $messages = [])
{
    $validator = \Illuminate\Support\Facades\Validator::make($data, $rules, $messages);
    if ($validator->fails()) {
        return $validator->errors();
    }
    return false;
}
