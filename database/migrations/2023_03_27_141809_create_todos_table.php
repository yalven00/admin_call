<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateTodosTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
     Schema::create('todos', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->timestamp('start_period');
            $table->timestamp('end_period');
            $table->string('title');
            $table->string('tag');
            $table->string('slug');
            $table->text('description');
            $table->boolean('is_daily_reminder')->default(false);
            $table->boolean('is_weekly_reminder')->default(false);
            $table->boolean('is_monthly_reminder')->default(false);
            $table->tynyint('status');
            $table->index('user_id');
            $table->datetime('expired_at');
            $table->tynyint('is_expired');
            $table->timestamps();
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('todos');
    }
}
