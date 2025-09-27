<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class AddFieldsToUsersTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('users', function (Blueprint $table) {
            $table->tinyInteger('blocked')->default(0)->index();
            $table->string('position')->nullable();
            $table->string('department')->nullable();
            $table->string('snils')->nullable();
            $table->string('first_name')->nullable(); //Имя
            $table->string('second_name')->nullable(); //Отчество
            $table->string('last_name')->nullable(); //Фамилия
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::table('users', function (Blueprint $table) {
            $table->dropColumn('blocked');
            $table->dropColumn('position');
            $table->dropColumn('department');
            $table->dropColumn('snils');
            $table->dropColumn('first_name');
            $table->dropColumn('second_name');
            $table->dropColumn('last_name');
        });
    }
}
