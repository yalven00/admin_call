<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateCallsTables extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('users', function (Blueprint $table) {
            $table->index('matrix_user');
        });

        Schema::create('calls', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->timestamp('created_at')->useCurrent();
            $table->timestamp('updated_at')->nullable();
            $table->timestamp('end_call_at')->nullable();
            $table->softDeletes();

            $table->unsignedSmallInteger('type');
            $table->unsignedSmallInteger('status');
            $table->unsignedInteger('ring_time')->default(0);

            $table->foreignId('user_id')
                ->references('id')
                ->on('users');

            $table->string('title')->nullable();
            $table->text('description')->nullable();
            $table->string('error')->nullable();

            $table->index('user_id');
        });

        Schema::create('calls_sip_users', function (Blueprint $table) {
            $table->foreignId('user_id')
                ->references('id')
                ->on('users');

            $table->timestamp('created_at')->useCurrent();
            $table->timestamp('updated_at')->nullable();
            $table->softDeletes();

            $table->string('number')->unique();
            $table->string('password');

            $table->index('user_id');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::table('users', function (Blueprint $table) {
            $table->dropIndex('users_matrix_user_index');
        });
        Schema::dropIfExists('calls');
        Schema::dropIfExists('calls_sip_users');
    }
}
