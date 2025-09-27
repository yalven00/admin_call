<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;
use \App\Models\Tasks\Events\Event;

class UpdateTasksEventsTable extends Migration
{
    private const WEEK_DAYS = ['is_mon', 'is_tue', 'is_wed', 'is_thur', 'is_fri', 'is_sat', 'is_sun'];

    /**
     * Run the migrations.
     */
    public function up()
    {
        Schema::dropColumns('tasks_events', [
            'task_id',
            'sprint_id',
        ]);

        Schema::table('tasks_events', function (Blueprint $table) {
            $table->unsignedSmallInteger('type')->default(Event::TYPE_ONLINE);
            $table->unsignedSmallInteger('is_all_day')->default(Event::IS_ALL_DAY_FALSE);
            $table->unsignedSmallInteger('is_invite_others')->default(Event::IS_INVITE_OTHER_FALSE);
            $table->timestamp('start_at');
            $table->unsignedSmallInteger('reply_type')->nullable();
            $table->text('description')->nullable();

            foreach (self::WEEK_DAYS as $column) {
                $table->unsignedSmallInteger($column)->nullable();
            }

            $table->unsignedSmallInteger('notification_type')->nullable();

            $table->renameColumn('name', 'title');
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

        Schema::create('tasks_events_users_relations', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->timestamp('created_at')->useCurrent();

            $table->foreignId('user_id')
                ->references('id')
                ->on('users')
                ->onDelete('cascade');

            $table->foreignId('event_id')
                ->references('id')
                ->on('tasks_events')
                ->onDelete('cascade');

            $table->index('user_id');
            $table->index('event_id');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down()
    {
        Schema::dropColumns('tasks_events', [
                'type',
                'is_all_day',
                'is_invite_others',
                'notification_type',
                'start_at',
                'reply_type',
                'description',
            ] + self::WEEK_DAYS);

        Schema::drop('tasks_events_relations');
        Schema::drop('tasks_events_users_relations');
    }
}
