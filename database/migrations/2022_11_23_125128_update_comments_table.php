<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class UpdateCommentsTable extends Migration
{
    /**
     * Run the migrations.
     */
    public function up()
    {
        Schema::table('tasks_comments', function (Blueprint $table) {
            $table->softDeletes();
            $table->nestedSet();
            $table->renameColumn('comment', 'text_comment');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down()
    {
        Schema::dropColumns('tasks_comments', ['deleted_at', '_lft', '_rgt', 'parent_id']);
        Schema::table('tasks_comments', function (Blueprint $table) {
            $table->renameColumn('text_comment', 'comment');
        });
    }
}
