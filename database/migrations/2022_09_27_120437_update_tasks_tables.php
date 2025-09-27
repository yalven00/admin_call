<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use \App\Models\Tasks\Task;

class UpdateTasksTables extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        $this->creteTasksTemplatesTable();
        $this->updateTasksHistoryTable();
        $this->createTasksCommentsTable();
        $this->updateTasksTable();
    }

    private function creteTasksTemplatesTable()
    {
        Schema::create('tasks_templates', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->timestamp('created_at')->useCurrent();
            $table->timestamp('updated_at')->nullable();
            $table->unsignedBigInteger('task_id')->index();

            $table->foreign('task_id')
                ->references('id')
                ->on('tasks');

            $table->foreignId('user_id')
                ->references('id')
                ->on('users');

            $table->jsonb('template');
        });
    }

    private function updateTasksTable()
    {
        Schema::table('tasks', function (Blueprint $table) {
            $table->unsignedBigInteger('chat_comment_id')->nullable()->index();
            $table->unsignedBigInteger('template_id')->nullable()->index();
        });
    }

    private function updateTasksHistoryTable()
    {
        Schema::table('tasks_history', function (Blueprint $table) {
            $table->jsonb('history_data');
            $table->softDeletes();
        });
    }

    private function createTasksCommentsTable()
    {
        Schema::create('tasks_comments', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->timestamp('created_at')->useCurrent();
            $table->timestamp('updated_at')->nullable();
            $table->unsignedBigInteger('task_id')->index();

            $table->foreign('task_id')
                ->references('id')
                ->on('tasks')
                ->onDelete('cascade');

            $table->foreignId('user_id')
                ->references('id')
                ->on('users');

            $table->text('comment');
        });
    }


    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('tasks_templates');
        Schema::dropIfExists('tasks_comments');
        Schema::dropColumns('tasks_history', ['history_data', 'deleted_at']);
        Schema::dropColumns('tasks', ['chat_comment_id', 'template_id']);
    }
}
