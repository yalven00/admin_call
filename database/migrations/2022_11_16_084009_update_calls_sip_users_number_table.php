<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class UpdateCallsSipUsersNumberTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('calls_sip_users', function (Blueprint $table) {
            $table->string('number')->nullable()->change();
            $table->dropUnique('calls_sip_users_number_unique');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::table('calls_sip_users', function (Blueprint $table) {
            $table->string('number')->unique()->change();
        });
    }
}
