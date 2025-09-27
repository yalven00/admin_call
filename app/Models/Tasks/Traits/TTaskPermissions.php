<?php

namespace App\Models\Tasks\Traits;

use App\Models\Tasks\Performer;

trait TTaskPermissions
{
    private array $rolesCache = [];
    private bool $isEmptyRolesCache = false;

    /**
     * Проверка роли исполнителя
     * @param int $userId
     * @return bool
     */
    public function isExecutorPermission(int $userId): bool
    {
        $roles = $this->loadRoles($userId);
        return $roles && in_array(Performer::ROLE_EXECUTOR, $roles, true);
    }

    /**
     * Проверка роли ответственного
     * @param int $userId
     * @return bool
     */
    public function isResponsiblePermission(int $userId): bool
    {
        $roles = $this->loadRoles($userId);
        return $roles && in_array(Performer::ROLE_RESPONSIBLE, $roles, true);
    }

    /**
     * Проверка роли наблюдателя
     * @param int $userId
     * @return bool
     */
    public function isObserverPermission(int $userId): bool
    {
        $roles = $this->loadRoles($userId);
        return $roles && in_array(Performer::ROLE_OBSERVER, $roles, true);
    }

    /**
     * Проверка прав на авторство задачи
     * @param int $userId
     * @return bool
     */
    public function isAuthorPermission(int $userId): bool
    {
        return $this->isAuthor($userId);
    }

    /**
     * Права на редактирование задачи(глобальное)
     * @param int $userId
     * @return bool
     */
    public function isEditTask(int $userId): bool
    {
        return $this->isAuthorPermission($userId);
    }

    /**
     * Права на изменение статуса
     * @param int $userId
     * @return bool
     */
    public function isChangeStatus(int $userId): bool
    {
        return $this->isAuthorPermission($userId) ||
            $this->isExecutorPermission($userId);
    }

    /**
     * Права на изменение приоритета
     * @param int $userId
     * @return bool
     */
    public function isChangePriority(int $userId): bool
    {
        return $this->isAuthorPermission($userId) ||
            $this->isResponsiblePermission($userId);
    }

    /**
     * Права на изменение даты окончания задачи
     * @param int $userId
     * @return bool
     */
    public function isChangeExpiredAt(int $userId): bool
    {
        return $this->isAuthorPermission($userId) ||
            $this->isExecutorPermission($userId) ||
            $this->isResponsiblePermission($userId);
    }

    /**
     * Ленивая загрузка ролей
     * @param int $userId
     * @return array
     */
    private function loadRoles(int $userId): array
    {
        if ($this->isEmptyRolesCache) {
            return [];
        }

        $this->isEmptyRolesCache = !($this->rolesCache = $this->rolesCache ?: $this->getRolesByUserId($userId));

        return $this->rolesCache;
    }
}
