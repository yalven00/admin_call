<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class UpdateSprintsTable extends Migration
{
    /**
     * Run the migrations.
     */
    public function up()
    {
        Schema::table('tasks_sprints', function (Blueprint $table) {
            $table->integer('duration')->default(\App\Models\Tasks\Sprints\Sprint::DURATION_2_WEEK);
            $table->integer('story_point_plan')->default(0);
            $table->integer('story_point_fact')->default(0);
            $table->integer('tasks_count')->default(0);
            $table->integer('tasks_done')->default(0);
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down()
    {
        Schema::dropColumns('tasks_sprints', [
            'duration',
            'story_point_plan',
            'story_point_fact',
            'tasks_count',
            'tasks_done',
        ]);
    }
}
