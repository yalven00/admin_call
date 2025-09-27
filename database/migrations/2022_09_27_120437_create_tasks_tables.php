<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;
use \App\Models\Tasks\Task;

class CreateTasksTables extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        $this->updateUsersTable();
        $this->createTasksTable();
        $this->createTasksTagsTable();
        $this->createTasksFilesTable();
        $this->createTasksHistoryTable();
        $this->createTasksPerformersTable();
        //comments
    }

    private function updateUsersTable()
    {
        Schema::table('users', function (Blueprint $table) {
            $table->softDeletes();
        });
    }

    private function createTasksTable()
    {
        Schema::create('tasks', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->timestamp('created_at')->useCurrent();
            $table->timestamp('updated_at')->nullable();
            $table->timestamp('expired_at')->nullable();

            $table->softDeletes();

            $table->foreignId('user_id')
                ->references('id')
                ->on('users');

            $table->unsignedSmallInteger('type')->default(Task::TYPE_TASK);
            $table->unsignedSmallInteger('status')->default(Task::STATUS_DRAFT);
            $table->unsignedSmallInteger('priority')->default(Task::PRIORITY_MEDIUM);
            $table->unsignedInteger('count_sub_tasks')->default(0);
            $table->unsignedInteger('count_files')->default(0);

            $table->nestedSet();

            $table->string('title');
            $table->text('description');

            $table->index('user_id');
            $table->index('type');
            $table->index('status');
            $table->index('priority');
            $table->index('title');
        });
    }

    private function createTasksTagsTable()
    {
        Schema::create('tasks_tags', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->timestamp('created_at')->useCurrent();
            $table->timestamp('updated_at')->nullable();
            $table->unsignedInteger('status')->default(\App\Models\Tasks\Tags\Tag::STATUS_ACTIVE);

            $table->softDeletes();

            $table->foreignId('user_id')
                ->references('id')
                ->on('users');

            $table->string('title');
            $table->string('description')->nullable();

            $table->index('title');
            $table->index('user_id');
            $table->index('status');
        });

        Schema::create('tasks_tags_relations', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->timestamp('created_at')->useCurrent();
            $table->timestamp('updated_at')->nullable();

            $table->foreignId('task_id')
                ->references('id')
                ->on('tasks')
                ->onDelete('cascade');

            $table->foreignId('tag_id')
                ->references('id')
                ->on('tasks_tags')
                ->onDelete('cascade');

            $table->index('task_id');
            $table->index('tag_id');
        });
    }

    private function createTasksFilesTable()
    {
        Schema::create('tasks_files', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->timestamp('created_at')->useCurrent();
            $table->timestamp('updated_at')->nullable();

            $table->softDeletes();

            $table->foreignId('task_id')
                ->references('id')
                ->on('tasks');

            $table->foreignId('user_id')
                ->references('id')
                ->on('users');

            $table->text('name');
            $table->text('original_name');
            $table->string('mime');
            $table->string('extension')->nullable();
            $table->bigInteger('size')->default(0);
            $table->text('path');
            $table->text('description')->nullable();
            $table->text('hash')->nullable();
            $table->string('disk')->default('public');

            $table->index('task_id');
        });
    }

    private function createTasksHistoryTable()
    {
        Schema::create('tasks_history', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->timestamp('created_at')->useCurrent();
            $table->timestamp('updated_at')->nullable();

            $table->foreignId('task_id')
                ->references('id')
                ->on('tasks');

            $table->foreignId('user_id')
                ->references('id')
                ->on('users');

            $table->text('title');

            $table->index('task_id');
        });
    }

    private function createTasksPerformersTable()
    {
        Schema::create('tasks_performers', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->timestamp('created_at')->useCurrent();
            $table->timestamp('updated_at')->nullable();

            $table->foreignId('task_id')
                ->references('id')
                ->on('tasks');

            $table->foreignId('user_id')
                ->references('id')
                ->on('users');

            $table->unsignedSmallInteger('role');

            $table->index(['task_id', 'user_id']);

            $table->unique(['task_id', 'user_id', 'role']);
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropColumns('users', ['deleted_at']);

        Schema::dropIfExists('tasks_performers');
        Schema::dropIfExists('tasks_history');
        Schema::dropIfExists('tasks_files');
        Schema::dropIfExists('tasks_tags_relations');
        Schema::dropIfExists('tasks_tags');
        Schema::dropIfExists('tasks');
    }
}
