<?php

namespace App\Models\Tasks\Traits;

use App\Models\User;
use App\Models\Tasks\History;

trait TTaskHistoryActions
{

    /**
     * @return bool
     */
    public function addToHistoryCreatedTask(): bool
    {
        return $this->addHistory([
            'title' => sprintf('%s(%d) добавил задачу - %s',
                $this->user->getNameSurname(),
                $this->user->id,
                $this->title,
            ),
            'history_data' => [
                'new' => $this->getAttributes(),
                'old' => [],
            ]
        ], $this->user);
    }

    /**
     * @param User $user
     * @return bool
     */
    public function addToHistoryUpdatedTask(User $user): bool
    {
        $details = [];
        foreach (['title', 'description', 'status', 'priority', 'type', 'parent_id'] as $keyField) {
            if ($this->isDirty($keyField)) {
                $details[$keyField] = [
                    'old' => $this->getOriginal($keyField),
                    'new' => $this->title,
                ];
            }
        }

        return $this->addHistory([
            'title' => sprintf('%s(%d) отредактировал задачу - %s',
                $user->getNameSurname(),
                $user->id,
                $this->title,
            ),
            'history_data' => [
                'new' => $this->getChanges(),
                'old' => $this->getOriginal(),
                'details' => $details
            ]
        ], $user);
    }

    /**
     * @param User $user
     * @return bool
     */
    public function addToHistoryDeletedTask(User $user): bool
    {
        return $this->addHistory([
            'title' => sprintf('%s(%d) удалил задачу - %s',
                $user->getNameSurname(),
                $user->id,
                $this->title,
            ),
            'history_data' => []
        ], $user);
    }

    /**
     * @param array $data
     * @param User $user
     * @return bool
     */
    public function addHistory(array $data, User $user): bool
    {
        $history = new History();
        $history
            ->fill($data)
            ->fill([
                'task_id' => $this->id,
                'user_id' => $user->id,
            ]);

        return $history->save();
    }
}
