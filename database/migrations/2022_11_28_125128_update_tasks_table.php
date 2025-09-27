<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;
use Illuminate\Support\Facades\DB;

class UpdateTasksTable extends Migration
{
    /**
     * Run the migrations.
     */
    public function up()
    {
        Schema::rename('attachments', 'file_attachments');
        Schema::rename('attachmentable', 'file_attachmentable');

        Schema::dropColumns('tasks_comments', ['task_id']);

        Schema::rename('tasks_comments', 'comments');

        Schema::create('comments_attachmentable', function (Blueprint $table) {
            $table->bigIncrements('id');

            $table->string('attachmentable_type');
            $table->unsignedInteger('attachmentable_id');
            $table->unsignedInteger('attachment_id');

            $table->index(['attachmentable_type', 'attachmentable_id']);

            $table->foreign('attachment_id')
                ->references('id')
                ->on('comments')
                ->onUpdate('cascade')
                ->onDelete('cascade');
        });

        Schema::table('tasks', function (Blueprint $table) {
            $table->integer('story_points')->default(0)->change();
        });

        DB::statement('UPDATE tasks set story_points = 0 WHERE story_points IS NULL;');
    }

    /**
     * Reverse the migrations.
     */
    public function down()
    {
        Schema::rename('comments', 'tasks_comments');
        Schema::drop('comments_attachmentable');

        Schema::rename('file_attachments', 'attachments');
        Schema::rename('file_attachmentable', 'attachmentable');
    }
}
