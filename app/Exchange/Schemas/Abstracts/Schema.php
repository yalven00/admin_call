<?php

namespace App\Exchange\Schemas\Abstracts;
use DB;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema as DbSchema;
use Illuminate\Support\Collection;

abstract class Schema
{
    protected $useTmp = true;

    protected function tmpTableName()
    {
        return "tmp_" . $this->tableName();
    }

    abstract protected function tableName();

    public function createTable($tableName = null)
    {
        if (is_null($tableName)){
            $tableName = $this->tableName();
        }
        if (!DbSchema::hasTable($tableName)) {
            DbSchema::create($tableName, $this->structure());
        }
    }

    public function deleteTable($tableName = null)
    {
        if (is_null($tableName)){
            $tableName = $this->tableName();
        }
        DbSchema::dropIfExists($tableName);
    }

    protected function structure()
    {
        return function (Blueprint $table) {};
    }

    public function switchTmp()
    {
        $this->deleteTable();
        DbSchema::rename($this->tmpTableName(), $this->tableName());
        $this->deleteTable($this->tmpTableName());
    }

    public function beforeInsert()
    {
        if ($this->useTmp) {
            $this->deleteTable($this->tmpTableName());
            $this->createTable($this->tmpTableName());
        }
    }

    public function afterInsert()
    {
        if ($this->useTmp) {
            $this->switchTmp();
        }
    }

    public function insertTable()
    {
        return $this->useTmp ? $this->tmpTableName() : $this->tableName();
    }

    public function insertData(Collection $data)
    {
        $table = $this->insertTable();

        $firstData = $data->first();
        if (!$firstData) {
            return;
        }

        $keys = collect($firstData)->keys()
            ->transform(function($key) {
                return "`".$key."`";
            })->implode(',');
        $query = "REPLACE INTO $table ($keys) values ";
        $inserts = $bindings = [];
        foreach ($data as $item){
            $qs = [];
            foreach ($item as $value){
                $qs[] = '?';
                $bindings[] = $value;
            }
            $inserts[] = '('.implode(",",$qs).')';
        }
        $query .= implode(",",$inserts);
        DB::connection()->insert($query, $bindings);
    }
}
