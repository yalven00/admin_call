<?php

namespace App\Models\File;

use Illuminate\Database\Eloquent\Relations\MorphToMany;

/**
 * Trait FileAttachable.
 */
trait FileAttachable
{
    /**
     * @param string|null $group
     *
     * @return MorphToMany
     */
    public function fileAttachment(string $group = null): MorphToMany
    {
        $query = $this->morphToMany(
            Attachment::class,
            'attachmentable',
            'file_attachmentable',
            'attachmentable_id',
            'attachment_id'
        );

        if ($group !== null) {
            $query->where('group', $group);
        }

        return $query
            ->orderBy('sort');
    }

    /**
     * @param string|null $group
     *
     * @return MorphToMany
     */
    public function files(): MorphToMany
    {
        return $this->fileAttachment();
    }
}
