<?php


namespace App\Models\Traits;


use Illuminate\Database\Eloquent\Model;
use DB;
use Illuminate\Support\Facades\Schema;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Str;

trait Supabase
{
    public function getTableById(int $id = 0) {
        return Str::snake(Str::pluralStudly(class_basename($this))) . '_' . $id;
    }
    public function createTable(string $table = '') {
        if (empty($table)) {
            $table = $this->getTable();
        } else {
            $this->setTable($table);
        }
        if (!Schema::hasTable($table)) {
            Schema::create($table, function (Blueprint $table) {
                $this->createAttributesCallback($table);
            });
        }
        try {
            DB::statement('alter publication supabase_realtime add table ' . $table . ';');
        } catch (\Exception $e) {}
        try {
            DB::statement('alter table ' . $table . ' enable row level security;');
        } catch (\Exception $e) {}
        try {
            DB::statement('create policy "Enable full access to everyone." on ' . $table . ' for all using ( true );');
        } catch (\Exception $e) {}
        return $this;
    }
    public function setAccess(string $table = '') {
        if (empty($table)) {
            $table = $this->getTable();
        }
        try {
            DB::statement('alter publication supabase_realtime add table ' . $table . ';');
        } catch (\Exception $e) {}
        try {
            DB::statement('alter table ' . $table . ' enable row level security;');
        } catch (\Exception $e) {}
        try {
            DB::statement('create policy "Enable full access to everyone." on ' . $table . ' for all using ( true );');
        } catch (\Exception $e) {}
        return $this;
    }
    public function setTableById(int $id, $createIfNotExist = true) {
        if ($createIfNotExist) {
            $this->createTable($this->getTableById($id));
        } else {
            $this->setTable($this->getTableById($id));
        }
        return $this;
    }
    public function createTableById(int $id) {
        $this->createTable($this->getTableById($id));
        return $this;
    }
}
