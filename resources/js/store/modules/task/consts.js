export const TASK_ROLE_ALL = 0;
export const TASK_ROLE_EXECUTOR = 1;
export const TASK_ROLE_AUTHOR = 2;
export const TASK_ROLE_RESPONSIBLE = 3;
export const TASK_ROLE_OBSERVER = 4;

export const TASK_TYPE_TASK = 1;
export const TASK_TYPE_DOCUMENT_FLOW = 2;

export const TASK_STATUS_DRAFT = 1;
export const TASK_STATUS_NEW = 2;
export const TASK_STATUS_IN_WORK = 3;
export const TASK_STATUS_DONE = 4;

export const TASK_PRIORITY_LOW = 1;
export const TASK_PRIORITY_MEDIUM = 2;
export const TASK_PRIORITY_HIGH = 3;

export const SPRINT_DURATION_WEEK = 1;
export const SPRINT_DURATION_2_WEEK = 2;
export const SPRINT_DURATION_4_WEEK = 3;
export const SPRINT_DURATION_USER = 4;

export const SPRINT_STATUS_DRAFT = 1;
export const SPRINT_STATUS_NEW = 2;
export const SPRINT_STATUS_IN_WORK = 3;
export const SPRINT_STATUS_DONE = 4;

export const STATUSES_LIST = [
    {
        id: TASK_STATUS_NEW,
        name: 'В очереди',
        iconClass: 'icon-plus status_new',
        itemClass: 'status_new',
        itemBgClass: 'status_new__bg status_new task-card-status_btn',
        iconBgClass: 'icon-plus',
    },
    {
        id: TASK_STATUS_IN_WORK,
        name: 'В работе',
        iconClass: 'icon-play-video',
        itemClass: 'status_work',
        itemBgClass: 'status_work__bg status_work task-card-status_btn',
        iconBgClass: 'icon-plus',
    },
    {
        id: TASK_STATUS_DONE,
        name: 'Завершена',
        iconClass: 'icon-stop-video status_finish',
        itemClass: 'status_finish',
        itemBgClass: 'status_finish__bg status_finish task-card-status_btn',
        iconBgClass: 'icon-stop-video',
    },
];

export const PRIORITIES_LIST = [
    {
        id: TASK_PRIORITY_LOW,
        name: 'Низкий',
        iconClass: 'priority_low icon-priority_low',
        itemClass: 'priority_low',
        itemBgClass: 'priority_low btn-preority-bg__low task-card-preority_btn',
        iconBgClass: 'icon-preority icon-priority_low',
    },
    {
        id: TASK_PRIORITY_MEDIUM,
        name: 'Средний',
        iconClass: 'priority_standart icon-priority_standart',
        itemClass: 'priority_standart',
        itemBgClass: 'priority_standart btn-preority-bg__standart task-card-preority_btn',
        iconBgClass: 'icon-preority icon-priority_standart',
    },
    {
        id: TASK_PRIORITY_HIGH,
        name: 'Высокий',
        iconClass: 'priority_critical icon-priority_critical',
        itemClass: 'priority_critical',
        itemBgClass: 'priority_critical btn-preority-bg__critical task-card-preority_btn',
        iconBgClass: 'icon-preority icon-priority_critical',
    },
];

export const TYPES_LIST = [
    {
        id: TASK_TYPE_TASK,
        name: 'Задача',
        iconClass: 'icon-check-circle',
    },
    {
        id: TASK_TYPE_DOCUMENT_FLOW,
        name: 'Документооборот',
        iconClass: 'icon-file-check',
    },
];

export const ROLES_LIST = [
    {
        id: TASK_ROLE_ALL,
        name: 'Все роли',
    },
    {
        id: TASK_ROLE_EXECUTOR,
        name: 'Исполнитель',
    },
    {
        id: TASK_ROLE_AUTHOR,
        name: 'Автор',
    },
    {
        id: TASK_ROLE_RESPONSIBLE,
        name: 'Ответственный',
    },
    {
        id: TASK_ROLE_OBSERVER,
        name: 'Наблюдатель',
    },
];

export const SPRINT_DURATIONS_LIST = [
    {
        id: SPRINT_DURATION_WEEK,
        name: '1 неделя',
    },
    {
        id: SPRINT_DURATION_2_WEEK,
        name: '2 недели',
    },
    {
        id: SPRINT_DURATION_4_WEEK,
        name: '4 недели',
    },
    {
        id: SPRINT_DURATION_USER,
        name: 'Пользовательская ?уточнить',
    },
];



