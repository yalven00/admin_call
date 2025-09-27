<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class UpdateTaskTables extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('tasks_sprints', function (Blueprint $table) {
            $table->renameColumn('name', 'title');

            $table->unsignedSmallInteger('status')->default(\App\Models\Tasks\Sprints\Sprint::STATUS_NOT_RUNNING);
        });
        Schema::table('tasks', function (Blueprint $table) {
            $table->unsignedSmallInteger('story_points')->nullable();
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::table('tasks_sprints', function (Blueprint $table) {
            $table->renameColumn('title', 'name');
        });

        Schema::dropColumns('tasks_sprints', ['status']);
        Schema::dropColumns('tasks', ['story_points']);
    }
}
