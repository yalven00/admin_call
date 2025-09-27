import {
    SPRINT_DETAIL_ERROR,
    SPRINT_DETAIL_REQUEST,
    SPRINT_DETAIL_SUCCESS,
    SPRINT_LIST_REQUEST,
    SPRINT_LIST_SUCCESS,

    SPRINT_UPDATING_REQUEST,
    SPRINT_UPDATING_SUCCESS,
    SPRINT_UPDATING_ERROR,

    SPRINT_CREATING_REQUEST,
    SPRINT_CREATING_SUCCESS,
    SPRINT_CREATING_ERROR,

    TASK_DETAIL_ERROR,
    TASK_DETAIL_REQUEST,
    TASK_DETAIL_SUCCESS,
    TASK_DETAIL_RESET,

    TASK_LIST_ERROR,
    TASK_LIST_FILTERS,
    TASK_LIST_REQUEST,
    TASK_LIST_SUCCESS,

    TASK_UPDATING_REQUEST,
    TASK_UPDATING_SUCCESS,
    TASK_UPDATING_ERROR,

    TASK_CREATING_REQUEST,
    TASK_CREATING_SUCCESS,
    TASK_CREATING_ERROR,

    EVENT_DETAIL_REQUEST,
    EVENT_DETAIL_SUCCESS,
    EVENT_DETAIL_ERROR,
    EVENT_DETAIL_RESET,

    EVENT_UPDATING_REQUEST,
    EVENT_UPDATING_SUCCESS,
    EVENT_UPDATING_ERROR,

    EVENT_CREATING_REQUEST,
    EVENT_CREATING_SUCCESS,
    EVENT_CREATING_ERROR,

} from './types';

import {TaskError, TaskService, SprintError, EventError} from "@/services/Task.service";

export default {

    async getListTasks({commit}, {page = null, filters = {}, params = {}}) {
        commit(TASK_LIST_REQUEST);

        try {
            const {tasks, count, lastPage} = await TaskService.getTaskList({page, filters, params});
            const result = {tasks, count, lastPage};
            commit(TASK_LIST_SUCCESS, result);
            return result;
        } catch (error) {
            if (error instanceof TaskError) {
                commit(TASK_LIST_ERROR, {errorCode: error.errorCode, errorMessage: error.message});
            } else {
                commit(TASK_LIST_ERROR, {errorCode: 500, errorMessage: "Internal Server Error"});
            }
        }
    },

    async setTaskDetail({commit}, taskDetail) {
        commit(TASK_DETAIL_SUCCESS, {taskDetail});
    },

    async getTaskById({commit}, payload) {
        commit(TASK_DETAIL_REQUEST);

        try {
            const taskDetail = await TaskService.getTaskById(payload.id);
            commit(TASK_DETAIL_SUCCESS, {taskDetail});
        } catch (error) {
            if (error instanceof TaskError) {
                commit(TASK_DETAIL_ERROR, {errorCode: error.errorCode, errorMessage: error.message});
            } else {
                commit(TASK_DETAIL_ERROR, {errorCode: 500, errorMessage: "Internal Server Error"});
            }
        }
    },

    async resetTaskDetail({commit}) {
        commit(TASK_DETAIL_RESET);
    },

    async updateTask({commit}, payload) {
        commit(TASK_UPDATING_REQUEST);

        try {
            const result = await TaskService.updateTask(payload.taskId, payload);
            commit(TASK_UPDATING_SUCCESS, {result});
            return result;
        } catch (error) {
            if (error instanceof TaskError) {
                commit(TASK_UPDATING_ERROR, {errorCode: error.errorCode, errorMessage: error.message});
            } else {
                commit(TASK_UPDATING_ERROR, {errorCode: 500, errorMessage: "Internal Server Error"});
            }
        }
    },

    async createTask({commit}, payload) {
        commit(TASK_CREATING_REQUEST);
        try {
            const result = await TaskService.createTask(payload);
            commit(TASK_CREATING_SUCCESS, {result});
        } catch (error) {
            if (error instanceof TaskError) {
                commit(TASK_CREATING_ERROR, {errorCode: error.errorCode, errorMessage: error.message});
            } else {
                commit(TASK_CREATING_ERROR, {errorCode: 500, errorMessage: "Internal Server Error"});
            }
        }
    },

    async setFilterData({commit}, payload) {
        commit(TASK_LIST_FILTERS, payload);
    },

    // SPRINTS !=============================

    async setSprintDetail({commit}, sprint) {
        commit(SPRINT_DETAIL_SUCCESS, {sprint});
    },

    async getSprintById({commit}, payload) {
        commit(SPRINT_DETAIL_REQUEST);

        try {
            const sprint = await TaskService.getSprintById(payload.id);
            commit(SPRINT_DETAIL_SUCCESS, {sprint});
            return sprint;
        } catch (error) {
            if (error instanceof SprintError) {
                commit(SPRINT_DETAIL_ERROR, {errorCode: error.errorCode, errorMessage: error.message});
            } else {
                commit(SPRINT_DETAIL_ERROR, {errorCode: 500, errorMessage: "Internal Server Error"});
            }
        }
    },

    async getSprintList({commit}, {page = null, filters = {}, params = {}}) {
        commit(SPRINT_LIST_REQUEST);

        try {
            const {sprints, count, lastPage} = await TaskService.getSprintList({page, filters, params});
            commit(SPRINT_LIST_SUCCESS, {sprints, count, lastPage});
        } catch (error) {
            if (error instanceof SprintError) {
                commit(TASK_LIST_ERROR, {errorCode: error.errorCode, errorMessage: error.message});
            } else {
                commit(TASK_LIST_ERROR, {errorCode: 500, errorMessage: "Internal Server Error"});
            }
        }
    },

    async updateSprint({commit}, payload) {
        commit(SPRINT_UPDATING_REQUEST);

        try {
            const result = await TaskService.updateSprint(payload.sprintId, payload);
            commit(SPRINT_UPDATING_SUCCESS, {result});
            return result;
        } catch (error) {
            if (error instanceof SprintError) {
                commit(SPRINT_UPDATING_ERROR, {errorCode: error.errorCode, errorMessage: error.message});
            } else {
                commit(SPRINT_UPDATING_ERROR, {errorCode: 500, errorMessage: "Internal Server Error"});
            }
        }
    },

    async finishSprint({commit}, payload) {
        commit(SPRINT_DETAIL_REQUEST);

        try {
            const result = await TaskService.finishSprint(payload.sprintId);
            commit(SPRINT_DETAIL_SUCCESS, {result});
            return result;
        } catch (error) {
            if (error instanceof SprintError) {
                commit(SPRINT_DETAIL_ERROR, {errorCode: error.errorCode, errorMessage: error.message});
            } else {
                commit(SPRINT_DETAIL_ERROR, {errorCode: 500, errorMessage: "Internal Server Error"});
            }
        }
    },

    async createSprint({commit}, payload) {
        commit(SPRINT_CREATING_REQUEST);
        try {
            const result = await TaskService.createSprint(payload);
            commit(SPRINT_CREATING_SUCCESS, {result});
        } catch (error) {
            if (error instanceof SprintError) {
                commit(SPRINT_CREATING_ERROR, {errorCode: error.errorCode, errorMessage: error.message});
            } else {
                commit(SPRINT_CREATING_ERROR, {errorCode: 500, errorMessage: "Internal Server Error"});
            }
        }
    },

    //Event ====
    async setEventDetail({commit}, eventDetail) {
        commit(EVENT_DETAIL_SUCCESS, {eventDetail});
    },

    async getEventById({commit}, payload) {
        commit(EVENT_DETAIL_REQUEST);

        try {
            const event = await TaskService.getEventById(payload.id);
            commit(EVENT_DETAIL_SUCCESS, {event});
            return event;
        } catch (error) {
            if (error instanceof EventError) {
                commit(EVENT_DETAIL_ERROR, {errorCode: error.errorCode, errorMessage: error.message});
            } else {
                commit(EVENT_DETAIL_ERROR, {errorCode: 500, errorMessage: "Internal Server Error"});
            }
        }
    },

    async createEvent({commit}, payload) {
        commit(EVENT_CREATING_REQUEST);
        try {
            const result = await TaskService.createEvent(payload);
            commit(EVENT_CREATING_SUCCESS, {result});
        } catch (error) {
            if (error instanceof EventError) {
                commit(EVENT_CREATING_ERROR, {errorCode: error.errorCode, errorMessage: error.message});
            } else {
                commit(EVENT_CREATING_ERROR, {errorCode: 500, errorMessage: "Internal Server Error"});
            }
        }
    },

    async updateEvent({commit}, payload) {
        commit(EVENT_UPDATING_REQUEST);

        try {
            const result = await TaskService.updateEvent(payload.eventId, payload);
            commit(EVENT_UPDATING_SUCCESS, {result});
            return result;
        } catch (error) {
            if (error instanceof EventError) {
                commit(EVENT_UPDATING_ERROR, {errorCode: error.errorCode, errorMessage: error.message});
            } else {
                commit(EVENT_UPDATING_ERROR, {errorCode: 500, errorMessage: "Internal Server Error"});
            }
        }
    },
};
