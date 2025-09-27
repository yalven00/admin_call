<?php

namespace App\Exchange\Schemas;


use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;
use App\Exchange\Schemas\Abstracts\Schema as AppSchema;

class CitiesSchema extends AppSchema
{
    protected function tableName()
    {
        return "cities";
    }

    protected function structure()
    {
        return function (Blueprint $table) {
            $table->unsignedInteger('id')->primary();
            $table->unsignedInteger('region_id')->index();
            $table->string('name');
            $table->char('subdomain', 50)->nullable()->index();
            $table->string('order_prefix')->nullable();
            $table->string('utm_campaign')->nullable();
            $table->tinyInteger('price_type');
        };
    }
}
