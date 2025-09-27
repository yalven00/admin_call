import {getConf} from './common';

const getTaskList = filter => axios.get(`tasks`, getConf({params: filter}));
const getTaskById = id => axios.get(`tasks/${id}`, getConf());
const updateTask = (id, data) => axios.patch(`tasks/${id}`, data, getConf());
const createTask = (data) => axios.post(`tasks`, data, getConf());
const deleteTask = id => axios.delete(`tasks/${id}`, getConf());

const getSprintList = filter => axios.get(`tasks/sprints`, getConf({params: filter}));
const getSprintById = id => axios.get(`tasks/sprints/${id}`, getConf());
const updateSprint = (id, data) => axios.patch(`tasks/sprints/${id}`, data, getConf());
const finishSprint = id => axios.post(`tasks/sprints/${id}/finish`, {}, getConf());
const createSprint = (data) => axios.post(`tasks/sprints`, data, getConf());

const getEventList = filter => axios.get(`tasks/events`, getConf({params: filter}));
const getEventById = id => axios.get(`tasks/events/${id}`, getConf());
const updateEvent = (id, data) => axios.patch(`tasks/events/${id}`, data, getConf());
const createEvent = (data) => axios.post(`tasks/events`, data, getConf());
const deleteEvent = id => axios.delete(`tasks/events/${id}`, getConf());

export default {
    getTaskList,
    getTaskById,
    updateTask,
    createTask,
    deleteTask,

    getSprintList,
    getSprintById,
    updateSprint,
    createSprint,
    finishSprint,

    getEventList,
    getEventById,
    updateEvent,
    createEvent,
    deleteEvent,
};
