<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class UpdateTasksEvents extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('tasks_events', function (Blueprint $table) {
            $table->foreignId('sprint_id')
                ->nullable()
                ->references('id')
                ->on('tasks_sprints')
                ->onDelete('cascade');

            $table->foreignId('task_id')
                ->nullable()
                ->references('id')
                ->on('tasks')
                ->onDelete('cascade');
        });

        Schema::dropIfExists('tasks_events_relations');
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::table('tasks_events', function (Blueprint $table) {
            $table->dropColumn(['sprint_id', 'task_id']);
        });

        Schema::create('tasks_events_relations', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->timestamp('created_at')->useCurrent();
            $table->unsignedBigInteger('sprint_id')->nullable();
            $table->unsignedBigInteger('task_id')->nullable();

            $table->foreign('sprint_id')
                ->references('id')
                ->on('tasks_sprints')
                ->onDelete('cascade');

            $table->foreign('task_id')
                ->references('id')
                ->on('tasks')
                ->onDelete('cascade');

            $table->foreignId('event_id')
                ->references('id')
                ->on('tasks_events')
                ->onDelete('cascade');

            $table->index('sprint_id');
            $table->index('task_id');
            $table->index('event_id');
        });
    }
}
