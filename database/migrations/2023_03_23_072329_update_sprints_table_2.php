<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class UpdateSprintsTable2 extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('tasks_sprints_performers', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->timestamp('created_at')->useCurrent();
            $table->timestamp('updated_at')->nullable();

            $table->foreignId('sprint_id')
                ->references('id')
                ->on('tasks_sprints');

            $table->foreignId('user_id')
                ->references('id')
                ->on('users');

            $table->unsignedSmallInteger('role');

            $table->index(['sprint_id', 'user_id']);

            $table->unique(['sprint_id', 'user_id', 'role']);
        });

        Schema::table('tasks_sprints', function (Blueprint $table) {
            $table->renameColumn('start_period', 'start_at');
            $table->renameColumn('end_period', 'expired_at');

            $table->foreignId('super_task_id')
                ->nullable()
                ->references('id')
                ->on('tasks')
                ->onDelete('cascade');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('tasks_sprints_performers');

        Schema::table('tasks_sprints', function (Blueprint $table) {
            $table->renameColumn('start_at', 'start_period');
            $table->renameColumn('expired_at', 'end_period');
            $table->dropColumn('super_task_id');
        });
    }
}
