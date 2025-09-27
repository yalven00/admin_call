<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateChecklistTable extends Migration
{
    /**
     * Run the migrations.
     */
    public function up()
    {
        Schema::create('tasks_check_list', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->integer('is_checked')->default(0);
            $table->string('name');

            $table->timestamp('created_at')->useCurrent();
            $table->timestamp('updated_at')->nullable();
            $table->softDeletes();

            $table->foreignId('user_id')
                ->references('id')
                ->on('users');

            $table->foreignId('task_id')
                ->references('id')
                ->on('tasks')
                ->onDelete('cascade');

            $table->index('task_id');
        });

        Schema::create('tasks_events', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->string('name');
            $table->string('location');

            $table->time('time_start');
            $table->time('time_end');

            $table->timestamp('created_at')->useCurrent();
            $table->timestamp('updated_at')->nullable();
            $table->softDeletes();

            $table->foreignId('sprint_id')
                ->references('id')
                ->on('tasks_sprints')
                ->onDelete('cascade');

            $table->foreignId('user_id')
                ->references('id')
                ->on('users');

            $table->foreignId('task_id')
                ->references('id')
                ->on('tasks')
                ->onDelete('cascade');

            $table->index('task_id');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down()
    {
        Schema::drop('tasks_check_list');
        Schema::drop('tasks_events');
    }
}
