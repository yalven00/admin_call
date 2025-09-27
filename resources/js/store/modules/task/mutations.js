import {
    TASK_LIST_REQUEST,
    TASK_LIST_SUCCESS,
    TASK_LIST_RESET,
    TASK_LIST_ERROR,
    TASK_LIST_FILTERS,

    TASK_DETAIL_REQUEST,
    TASK_DETAIL_SUCCESS,
    TASK_DETAIL_ERROR,
    TASK_DETAIL_RESET,

    SPRINT_DETAIL_REQUEST,
    SPRINT_DETAIL_ERROR,
    SPRINT_DETAIL_SUCCESS,

    SPRINT_LIST_SUCCESS,
    SPRINT_LIST_REQUEST,

    TASK_UPDATING_SUCCESS,
    TASK_UPDATING_REQUEST,
    TASK_UPDATING_ERROR,

    TASK_CREATING_SUCCESS,
    TASK_CREATING_REQUEST,
    TASK_CREATING_ERROR,

    SPRINT_UPDATING_SUCCESS,
    SPRINT_UPDATING_REQUEST,
    SPRINT_UPDATING_ERROR,

    SPRINT_CREATING_SUCCESS,
    SPRINT_CREATING_REQUEST,
    SPRINT_CREATING_ERROR,

    EVENT_DETAIL_REQUEST,
    EVENT_DETAIL_SUCCESS,
    EVENT_DETAIL_ERROR,
    EVENT_DETAIL_RESET,

    EVENT_CREATING_SUCCESS,
    EVENT_CREATING_REQUEST,
    EVENT_CREATING_ERROR,

    EVENT_UPDATING_SUCCESS,
    EVENT_UPDATING_REQUEST,
    EVENT_UPDATING_ERROR,

} from './types';

export default {
    [TASK_LIST_REQUEST](state) {
        state.taskListRequest = true;
        state.taskListResult = [];
        state.taskCountResult = null;
        state.taskListError = '';
        state.taskListErrorCode = 0;
    },
    [TASK_LIST_SUCCESS](state, {tasks, count, lastPage}) {
        state.taskListRequest = false;
        state.taskListResult = tasks;
        state.taskCountResult = count;
        state.taskLastPage = lastPage;
        state.taskListError = '';
        state.taskListErrorCode = 200;
    },
    [TASK_LIST_RESET](state) {
        state.taskListRequest = false;
        state.taskListResult = [];
        // state.taskListFilters = {};
        state.taskListError = '';
        state.taskListErrorCode = 0;
    },
    [TASK_LIST_ERROR](state, {errorCode, errorMessage}) {
        state.taskListRequest = false;
        state.taskListError = errorMessage;
        state.taskListErrorCode = errorCode;
    },
    // [TASK_LIST_FILTERS](state, filters) {
    //     state.taskListFilters = {...filters};
    // },
    [TASK_DETAIL_REQUEST](state) {
        state.taskDetailRequest = true;
        state.taskDetailResult = null;
        state.taskDetailErrorCode = 0;
        state.taskDetailError = '';
    },
    [TASK_DETAIL_SUCCESS](state, {taskDetail}) {
        state.taskDetailRequest = false;
        state.taskDetailResult = taskDetail;
        state.taskDetailErrorCode = 200;
        state.taskDetailError = '';
    },
    [TASK_DETAIL_ERROR](state, {errorCode, errorMessage}) {
        state.taskDetailRequest = false;
        state.taskDetailErrorCode = errorCode;
        state.taskDetailError = errorMessage;
    },
    [TASK_DETAIL_RESET] (state) {
        state.taskDetailRequest = false;
        state.taskDetailResult = null;
        state.taskDetailErrorCode = 0;
        state.taskDetailError = '';
    },
    [TASK_UPDATING_SUCCESS] (state, {result}) {
        state.taskUpdatingRequest = false
        state.taskUpdatingResult = result
    },
    [TASK_UPDATING_REQUEST] (state) {
        state.taskUpdatingRequest = true
    },
    [TASK_UPDATING_ERROR] (state, {errorCode, errorMessage}) {
        state.taskUpdatingRequest = false;
        state.taskErrors = errorMessage
        state.taskErrorCode = errorCode
    },
    [TASK_CREATING_SUCCESS] (state, {result}) {
        state.taskCreatingRequest = false
        state.taskCreatingResult = result
        state.taskErrorCode = 200
    },
    [TASK_CREATING_REQUEST] (state) {
        state.taskCreatingRequest = true
    },
    [TASK_CREATING_ERROR] (state, {errorCode, errorMessage}) {
        state.taskCreatingRequest = false;
        state.taskErrors = errorMessage
        state.taskErrorCode = errorCode
    },
    [SPRINT_DETAIL_ERROR](state, {errorCode, errorMessage}) {
        state.sprintDetailRequest = false;
        state.sprintDetailErrorCode = errorCode;
        state.sprintDetailError = errorMessage;
    },
    [SPRINT_DETAIL_REQUEST](state) {
        state.sprintDetailRequest = true;
        state.sprintDetailResult = [];
        state.sprintDetailErrorCode = 0;
        state.sprintDetailError = '';
    },
    [SPRINT_DETAIL_SUCCESS](state, {sprint}) {
        state.sprintDetailDRequest = false;
        state.sprintDetailResult = sprint;
        state.sprintDetailErrorCode = 0;
        state.sprintDetailError = '';
    },
    [SPRINT_LIST_REQUEST](state) {
        state.sprintListRequest = true;
        state.sprintListResult = [];
    },
    [SPRINT_LIST_SUCCESS](state, {sprints, count, lastPage}) {
        state.sprintListRequest = false;
        state.sprintListResult = sprints;
    },
    [SPRINT_UPDATING_SUCCESS] (state, {result}) {
        state.sprintUpdatingRequest = false
        state.sprintUpdatingResult = result
    },
    [SPRINT_UPDATING_REQUEST] (state) {
        state.sprintUpdatingRequest = true
    },
    [SPRINT_UPDATING_ERROR] (state, {errorCode, errorMessage}) {
        state.sprintUpdatingRequest = false;
        state.sprintErrors = errorMessage
        state.sprintErrorCode = errorCode
    },
    [SPRINT_CREATING_SUCCESS] (state, {result}) {
        state.sprintCreatingRequest = false
        state.sprintCreatingResult = result
        state.sprintErrorCode = 200
    },
    [SPRINT_CREATING_REQUEST] (state) {
        state.sprintCreatingRequest = true
    },
    [SPRINT_CREATING_ERROR] (state, {errorCode, errorMessage}) {
        state.sprintCreatingRequest = false;
        state.sprintErrors = errorMessage
        state.sprintErrorCode = errorCode
    },
    [EVENT_DETAIL_ERROR](state, {errorCode, errorMessage}) {
        state.eventDetailRequest = false;
        state.eventDetailErrorCode = errorCode;
        state.eventDetailError = errorMessage;
    },
    [EVENT_DETAIL_REQUEST](state) {
        state.eventDetailRequest = true;
        state.eventDetailResult = [];
        state.eventDetailErrorCode = 0;
        state.eventDetailError = '';
    },
    [EVENT_DETAIL_SUCCESS](state, {event}) {
        state.eventDetailDRequest = false;
        state.eventDetailResult = event;
        state.eventDetailErrorCode = 0;
        state.eventDetailError = '';
    },
    [EVENT_UPDATING_SUCCESS] (state, {result}) {
        state.eventUpdatingRequest = false
        state.eventUpdatingResult = result
    },
    [EVENT_UPDATING_REQUEST] (state) {
        state.eventUpdatingRequest = true
    },
    [EVENT_UPDATING_ERROR] (state, {errorCode, errorMessage}) {
        state.eventUpdatingRequest = false;
        state.eventErrors = errorMessage
        state.eventErrorCode = errorCode
    },
    [EVENT_CREATING_SUCCESS] (state, {result}) {
        state.eventCreatingRequest = false
        state.eventCreatingResult = result
        state.eventErrorCode = 200
    },
    [EVENT_CREATING_REQUEST] (state) {
        state.eventCreatingRequest = true
    },
    [EVENT_CREATING_ERROR] (state, {errorCode, errorMessage}) {
        state.eventCreatingRequest = false;
        state.eventErrors = errorMessage
        state.eventErrorCode = errorCode
    },
};
