<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateTasksSprintsTables extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('tasks_sprints', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->timestamp('created_at')->useCurrent();
            $table->timestamp('updated_at')->nullable();
            $table->timestamp('start_period');
            $table->timestamp('end_period');

            $table->softDeletes();

            $table->foreignId('user_id')
                ->references('id')
                ->on('users');

            $table->string('name');
            $table->text('description');

            $table->index('user_id');
            $table->index('name');
        });

        Schema::create('tasks_sprints_relations', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->timestamp('created_at')->useCurrent();
            $table->timestamp('updated_at')->nullable();
            $table->integer('order')->nullable();

            $table->foreignId('task_id')
                ->references('id')
                ->on('tasks')
                ->onDelete('cascade');

            $table->foreignId('sprint_id')
                ->references('id')
                ->on('tasks_sprints')
                ->onDelete('cascade');

            $table->index('task_id');
            $table->index('sprint_id');
        });
    }


    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('tasks_sprints_relations');
        Schema::dropIfExists('tasks_sprints');
    }
}
