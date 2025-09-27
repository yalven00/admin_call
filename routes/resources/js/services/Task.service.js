import Vue from "vue";

const has = Object.prototype.hasOwnProperty;

class TaskError extends Error {
    constructor(errorCode, message) {
        super(message);
        this.name = this.constructor.name;
        this.message = message;
        this.errorCode = errorCode;
    }
}

class SprintError extends TaskError {
}

class EventError extends TaskError {
}

const TaskService = {
    getTaskList: async function ({page, filters = {}, params = {}}) {
        try {
            const searchParams = new URLSearchParams();

            if (page !== null && page !== 1) {
                searchParams.append('page', page);
            }

            Object.keys(filters).forEach(e => {
                searchParams.append('filter[' + e + ']', filters[e]);
            });

            Object.keys(params).forEach(e => {
                searchParams.append(e, params[e]);
            });

            const response = await Vue.api.task.getTaskList(searchParams).then(res => res.data);

            return {
                tasks: response.data,
                count: response?.meta?.total || 0,
                lastPage: response?.meta?.last_page || 0,
                // links: response?.links || [],
            };
        } catch (error) {
            throw new TaskError(error.response.status, error.response.data);
        }
    },
    getTaskById: async function (id) {
        try {
            return await Vue.api.task.getTaskById(id).then(res => res.data);
        } catch (error) {
            throw new TaskError(error.response.status, error.response.data);
        }
    },
    createTask: async function (newTask) {
        const data = {
            title: newTask.title,
            description: newTask.description,
            status: newTask?.status,
            start_at: newTask?.start_at,
            expired_at: newTask?.expired_at,
            duration: newTask?.duration,
            //....
        };

        if (has.call(newTask, 'parent_task')) {
            data.parent_id = newTask.parent_task?.id;
        }

        //todo refactor
        if (has.call(newTask, 'sub_tasks')) {
            data.sub_tasks = newTask.sub_tasks.map(t => t.id);
        }

        if (has.call(newTask, 'files')) {
            data.files_ids = newTask.files.map(t => t.id);
        }

        if (has.call(newTask, 'tags')) {
            data.tags = newTask.tags.map(t => t.id);
        }

        if (has.call(newTask, 'members')) {
            data.members.executors = newTask.members?.executors.map(t => t.id);
            data.members.responsible = newTask.members?.responsible.map(t => t.id);
            data.members.observers = newTask.members?.observers.map(t => t.id);
        }

        try {
            return await Vue.api.task.createTask(data).then(res => res.data);
        } catch (error) {
            throw new TaskError(error.response.status, error.response.data);
        }
    },
    updateTask: async function (taskId, data) {
        if (has.call(data, 'parent_task')) {
            data.parent_id = data.parent_task?.id;
        }

        //todo refactor
        if (has.call(data, 'sub_tasks')) {
            data.sub_tasks = data.sub_tasks.map(t => t.id);
        }

        if (has.call(data, 'files')) {
            data.files_ids = data.files.map(t => t.id);
        }

        if (has.call(data, 'tags')) {
            data.tags = data.tags.map(t => t.id);
        }

        if (has.call(data, 'members')) {
            data.members.executors = data.members?.executors.map(t => t.id);
            data.members.responsible = data.members?.responsible.map(t => t.id);
            data.members.observers = data.members?.observers.map(t => t.id);
        }

        try {
            return await Vue.api.task.updateTask(taskId, data).then(res => res.data);
        } catch (error) {
            throw new TaskError(error.response.status, error.response.data);
        }
    },

    getSprintList: async function ({page, filters = {}, params = {}}) {
        try {
            const searchParams = new URLSearchParams();

            if (page !== null && page !== 1) {
                searchParams.append('page', page);
            }

            Object.keys(filters).forEach(e => {
                searchParams.append('filter[' + e + ']', filters[e]);
            });

            Object.keys(params).forEach(e => {
                searchParams.append(e, params[e]);
            });

            const response = await Vue.api.task.getSprintList(searchParams).then(res => res.data);

            return {
                sprints: response.data,
                count: response?.meta?.total || 0,
                lastPage: response?.meta?.last_page || 0,
            };
        } catch (error) {
            throw new SprintError(error.response.status, error.response.data);
        }
    },
    getSprintById: async function (id) {
        try {
            return await Vue.api.task.getSprintById(id).then(res => res.data);
        } catch (error) {
            throw new SprintError(error.response.status, error.response.data);
        }
    },
    createSprint: async function (newSprint) {
        const data = {
            title: newSprint.title,
            description: newSprint.description,
            status: newSprint?.status,
            start_period: newSprint?.start_period,
            end_period: newSprint?.end_period,
            //....
        };

        try {
            return await Vue.api.task.createSprint(data).then(res => res.data);
        } catch (error) {
            throw new SprintError(error.response.status, error.response.data);
        }
    },
    updateSprint: async function (id, data) {
        try {
            return await Vue.api.task.updateSprint(id, data).then(res => res.data);
        } catch (error) {
            throw new SprintError(error.response.status, error.response.data);
        }
    },
    finishSprint: async function (id) {
        try {
            return await Vue.api.task.finishSprint(id).then(res => res.data);
        } catch (error) {
            throw new SprintError(error.response.status, error.response.data);
        }
    },
    getEventById: async function (id) {
        try {
            return await Vue.api.task.getEventById(id).then(res => res.data);
        } catch (error) {
            throw new EventError(error.response.status, error.response.data);
        }
    },
    createEvent: async function (newEvent) {
        const data = {
            title: newEvent.title,
            description: newEvent.description,
            status: newEvent?.status,
            start_period: newEvent?.start_period,
            end_period: newEvent?.end_period,
            //....
        };

        try {
            return await Vue.api.task.createEvent(data).then(res => res.data);
        } catch (error) {
            throw new EventError(error.response.status, error.response.data);
        }
    },
    updateEvent: async function (id, data) {
        try {
            return await Vue.api.task.updateEvent(id, data).then(res => res.data);
        } catch (error) {
            throw new EventError(error.response.status, error.response.data);
        }
    },
};
export {TaskService, TaskError, SprintError, EventError};
