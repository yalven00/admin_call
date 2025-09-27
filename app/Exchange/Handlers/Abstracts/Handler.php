<?php

namespace App\Exchange\Handlers\Abstracts;

use App\Cache\CatalogCacheStrategy;
use App\Cache\CatalogFilterCacheStrategy;
use App\Cache\NodesCacheStrategy;
use App\Exchange\ExchangeService;
use App\Exchange\Handlers\Items\Item;
use App\Exchange\Schemas\Abstracts\Schema;
use App\Mail\ExceptionOccurred;
use Cache;
use DateTime;
use DB;
use DOMDocument;
use Log;
use Mail;
use XMLReader;

abstract class Handler
{
    const PARSE_LIMIT = 500;

    /**
     * @var XMLReader
     */
    protected $reader;

    protected $file;

    protected $parsedData;

    protected $sizeSavedData;

    protected $schemas = [];

    public function __construct($file, $schemas = [])
    {
        $this->reader = new XMLReader();
        $this->file = $file;
        $this->schemas = $schemas;
        foreach (array_keys($this->schemas) as $schemaKey){
            $this->parsedData[$schemaKey] = [];
            $this->sizeSavedData[$schemaKey] = 0;
        }
    }

    protected function openFile()
    {
        $this->reader->open($this->file);
    }

    public function process()
    {
        $this->preProcess();

        $this->processFile();

        $this->postProcess();

        return $this->sizeSavedData;
    }

    abstract protected function processFile();

    protected function preProcess()
    {
        foreach (array_keys($this->schemas) as $schemaKey){
            $this->getSchema($schemaKey)->beforeInsert();
        }
    }

    protected function postProcess()
    {
        //так как записываем пачками, могла остаться часть записей который распарсились, но не записались в БД
        foreach (array_keys($this->schemas) as $schemaKey){
            $this->saveParsedData($schemaKey);
        }

        foreach (array_keys($this->schemas) as $schemaKey){
            $this->getSchema($schemaKey)->afterInsert();
        }
    }


    protected function readToFirstItem($nodeName)
    {
        while ($this->reader->name !== $nodeName){
            if (!$this->reader->read()){
                throw new \Exception('Не найден тег ' . $nodeName);
            }
        }
    }

    /**
     * @param $schemaKey
     * @return Schema
     * @throws \Exception
     */
    public function getSchema($schemaKey)
    {
        if (isset($this->schemas[$schemaKey])){
            return new $this->schemas[$schemaKey];
        }
        throw new \Exception("Wrong schema key $schemaKey or not exist schema in schemas array");
    }

    /**
     * @return Item
     */
    protected function getItem()
    {
        return new Item(simplexml_import_dom((new DOMDocument)->importNode($this->reader->expand(), true)));
    }

    protected function parseCurrentItem()
    {
        // override
    }

    protected function parseData($nodeName, $parseItemFunc = null)
    {
        $this->openFile();
        $this->readToFirstItem($nodeName);
        while ($this->reader->name === $nodeName)
        {
            if (is_callable($parseItemFunc)){
                $parseItemFunc();
            }
            else{
                $this->parseCurrentItem();
            }
            $this->reader->next($nodeName);
        }
        $this->reader->close();
    }

    protected function setParsedData($schemaKey, $data)
    {
        $this->parsedData[$schemaKey][] = $data;
        if (sizeof($this->parsedData[$schemaKey]) > static::PARSE_LIMIT){
            $this->saveParsedData($schemaKey);
        }
    }

    protected function saveParsedData($schemaKey)
    {
        $data = collect($this->parsedData[$schemaKey]);

        if (sizeof($data)){
            $this->getSchema($schemaKey)->insertData($data);

            $this->sizeSavedData[$schemaKey] += sizeof($data);
            $this->parsedData[$schemaKey] = [];
        }
    }
}
