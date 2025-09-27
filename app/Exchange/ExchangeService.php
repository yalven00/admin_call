<?php

namespace App\Exchange;


use App\Jobs\HandleExchange;
use Illuminate\Support\Arr;
use Cache;
use Exception;
use Illuminate\Http\UploadedFile;
use Storage;
use XMLReader;

class ExchangeService
{
    private $handlers;

    public function __construct()
    {
        $this->handlers = config('exchange');
    }

    public function getRootTag($file)
    {
        $reader = new XMLReader();
        $reader->open($file);
        while ($reader->read()){
            if ($reader->nodeType == XMLReader::ELEMENT){
                return $reader->name;
            }
        }
        throw new Exception("Root tag not found");
    }

    public function findHandler($value, $key)
    {
        foreach ($this->handlers as $handlerKey => $handlerData){
            if ($handlerData[$key] == $value){
                return $handlerKey;
            }
        }
        throw new Exception("Not found handler for key: $key and value: $value");
    }

    public function getHandlerProperty($handlerKey, $property)
    {
        $value = Arr::get($this->handlers[$handlerKey], $property);
        if (is_null($value)) {
            throw new Exception("Not found property $property for handler: $handlerKey");
        }
        return $value;
    }

    public function handleFile(UploadedFile $file)
    {
        $rootTag = $this->getRootTag($file->getRealPath());

        $handlerKey = $this->findHandler($rootTag, 'root_tag');
        $handlerClass = $this->getHandlerProperty($handlerKey, 'handler');

        $fileName = (new \ReflectionClass($handlerClass))->getShortName() . '.' . $file->extension();
        $filePath = $file->storeAs('exchange', $fileName);

        $this->dispatchHandler($handlerKey, $filePath);
    }

    public function dispatchHandler($handlerKey, $filePath)
    {
        $status = Arr::get($this->getHandlerInfo($handlerKey), 'status');
        if (!in_array($status, ['queued', 'start'])) {

            $info = [
                'status' => 'queued',
                'file_path' => $filePath,
            ];
            $this->setHandlerInfo($handlerKey, $info, false);

            $fullPath = Storage::path($filePath);
            dispatch(new HandleExchange($handlerKey, $fullPath));
        }
    }

    public function setHandlerInfo($handlerKey, $info, $merge = true)
    {
        if ($merge){
            $handlerInfo = Cache::tags('exchange_handlers')->get($handlerKey, []);
            $info = array_merge($handlerInfo, $info);
        }
        Cache::tags('exchange_handlers')->set($handlerKey, $info);
    }

    public function getHandlerInfo($handlerKey)
    {
        return Cache::tags('exchange_handlers')->get($handlerKey, ['not used']);
    }

    public function getHandlersInfo()
    {
        $info = [];
        foreach ($this->handlers as $handlerKey => $handler){
            $handlerInfo = $this->getHandlerInfo($handlerKey);
            $handlerInfo['key'] = $handlerKey;
            $info[] = $handlerInfo;
        }
        return $info;
    }

    public function dumpHandlersInfo()
    {
        $result = [];
        foreach ($this->handlers as $handlerKey => $handler) {
            $result[$handlerKey] = $this->getHandlerInfo($handlerKey);
        }
        return $result;
    }

    public function importDumpHandlersInfo($dump)
    {
        foreach ($dump as $handlerKey => $handlerInfo) {
            $this->setHandlerInfo($handlerKey, $handlerInfo);
        }
    }
}
