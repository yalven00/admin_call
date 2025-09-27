<?php

namespace App\Models\Comment;

use Illuminate\Database\Eloquent\Model;

/**
 * Class CommentsAttachmentable.
 */
class CommentsAttachmentable extends Model
{
    /**
     * @var bool
     */
    public $timestamps = false;
    /**
     * @var string
     */
    protected $table = 'comments_attachmentable';
}
