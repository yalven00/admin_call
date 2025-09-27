export default function initialState() {
    return {
        taskListRequest: false,
        taskListResult: [],
        taskListFilters: {},
        taskListErrorCode: 0,
        taskCountResult: null,
        taskLastPage: null,
        taskListError: '',

        taskCreatingRequest: false,
        taskCreatingResult: null,

        taskUpdatingRequest: false,
        taskUpdatingResult: null,

        taskErrors: '',
        taskErrorCode: 0,

        taskDetailRequest: false,
        taskDetailResult: null,
        taskDetailErrorCode: 0,
        taskDetailError: '',

        sprintDetailRequest: false,
        sprintDetailResult: null,
        sprintDetailErrorCode: 0,
        sprintDetailError: '',

        eventDetailRequest: false,
        eventDetailResult: null,
        eventDetailErrorCode: 0,
        eventDetailError: '',

        eventCreatingRequest: false,
        eventCreatingResult: null,

        eventUpdatingRequest: false,
        eventUpdatingResult: null,

        sprintListRequest: false,
        sprintListResult: [],

        sprintCreatingRequest: false,
        sprintCreatingResult: null,

        sprintUpdatingRequest: false,
        sprintUpdatingResult: null,

        sprintErrors: '',
        sprintErrorCode: 0,
    }
}
