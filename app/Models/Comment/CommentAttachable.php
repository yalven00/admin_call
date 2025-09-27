<?php

namespace App\Models\Comment;

use Illuminate\Database\Eloquent\Relations\MorphToMany;

/**
 * Trait CommentAttachable.
 */
trait CommentAttachable
{
    /**
     * @return MorphToMany
     */
    public function commentAttachment(): MorphToMany
    {
        $query = $this->morphToMany(
            Comment::class,
            'attachmentable',
            'comments_attachmentable',
            'attachmentable_id',
            'attachment_id'
        );

        return $query->orderBy('created_at');
    }

    /**
     * @return MorphToMany
     */
    public function comments(): MorphToMany
    {
        return $this->commentAttachment();
    }
}
