<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class UpdateAttachmentableTable extends Migration
{
    /**
     * Run the migrations.
     */
    public function up()
    {
        Schema::table('file_attachmentable', function (Blueprint $table) {
            $table->unique([
                'attachmentable_type',
                'attachmentable_id',
                'attachment_id',
            ]);
        });

        Schema::table('comments_attachmentable', function (Blueprint $table) {
            $table->unique([
                'attachmentable_type',
                'attachmentable_id',
                'attachment_id',
            ]);
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down()
    {
    }
}
