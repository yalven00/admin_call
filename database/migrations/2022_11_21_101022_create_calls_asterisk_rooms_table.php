<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateCallsAsteriskRoomsTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('calls_asterisk_rooms', function (Blueprint $table) {
            $table->unsignedInteger('asterisk_room')->unique();
            $table->string('matrix_room')->unique();
            $table->timestamps();
            $table->unsignedBigInteger('created_by');
            $table->primary('asterisk_room');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('calls_asterisk_rooms');
    }
}
