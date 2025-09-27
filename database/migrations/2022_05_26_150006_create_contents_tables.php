<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateContentsTables extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::dropIfExists('pages');
        Schema::dropIfExists('pages_categories');
        Schema::dropIfExists('pages_parents');
        Schema::dropIfExists('images');
        Schema::create('pages', function (Blueprint $table) {
            $table->id();
            $table->char('code')->index()->nullable();
            $table->unsignedBigInteger('category_id')->index();
            $table->char('title')->index();
            $table->text('preview_text');
            $table->longText('content');
            $table->tinyInteger('visible')->index();
            $table->unsignedBigInteger('order')->index();
            $table->unsignedBigInteger('image_id')->nullable()->index();
            $table->char('path')->nullable()->index();
            $table->unsignedBigInteger('created_by');
            $table->unsignedBigInteger('updated_by')->nullable();
            $table->timestamps();
        });

        Schema::create('pages_categories', function (Blueprint $table) {
            $table->id();
            $table->char('code')->index()->nullable();
            $table->unsignedBigInteger('parent_id')->index();
            $table->char('title')->index();
            $table->unsignedBigInteger('image_id')->nullable()->index();
            $table->char('path')->nullable()->index();
            $table->tinyInteger('template_type')->nullable();
            $table->unsignedBigInteger('created_by');
            $table->unsignedBigInteger('updated_by')->nullable();
            $table->timestamps();
        });

        Schema::create('pages_parents', function (Blueprint $table) {
            $table->unsignedBigInteger('page_id')->index();
            $table->unsignedBigInteger('category_id')->index();
            $table->unsignedBigInteger('nesting');
        });

        Schema::create('images', function (Blueprint $table) {
            $table->id();
            $table->char('path');
            $table->char('original_name');
            $table->char('alt')->nullable();
            $table->double('size')->nullable();
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('pages');
        Schema::dropIfExists('pages_categories');
        Schema::dropIfExists('pages_parents');
        Schema::dropIfExists('images');
    }
}
