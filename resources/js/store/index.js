import Vue from 'vue';
import Vuex from 'vuex';
import janus from './modules/janus';
import sip from './modules/sip';
import textroom from './modules/textroom';
import videoroom from './modules/videoroom';
import notification from './modules/notification';
import {moduleCall} from './modules/call';
import matrixClient from '../matrix';
import JsSIPService from '@/services/JsSIP.service';
import {moduleTask} from "./modules/task";

Vue.use(Vuex);

const state = {
    title: null,
    user: {
        name: '',
        sip: {
            number: null,
            password: null,
        }
    },
    modal: null,
    matrixClient: null,
    online: {},
};

const getters = {
    title: (state) => {
        return state.title;
    },
    user: (state) => {
        return state.user;
    },
    matrixClient: (state) => {
        return state.matrixClient;
    },
    modal: (state) => {
        return state.modal;
    },
    online: (state) => {
        return state.online;
    },
};

const mutations = {
    title: (state, t) => {
        state.title = t;
    },
    user: (state, u) => {
        state.user = u;

        state.matrixClient = matrixClient.createClient(u, false);

        /**
         * todo - уточнить про то что при переключении на другого юзера(функционал в админке) будет происходить и авторизация его в FS
         */
        if (JsSIPService.getTelephone() === null && u.sip.number) {
            JsSIPService.setTelephone({
                user: u.sip.number,
                password: u.sip.password,
                display_name: u.name
            });
        }
    },
    modal: (state, m) => {
        state.modal = m;
    },
    online: (state, val) => {
        let online = {};
        let d = new Date();
        for (let id in val) {
            online[id] = {
                timestamp: val[id],
                active: !!val[id] && d.setMinutes(d.getMinutes() - 30) > (new Date(val[id])).valueOf() ? true : false,
            };
        }
        state.online = online;
    },
};

const actions = {
    setModal({state, commit}, modal) {
        commit('modal', modal);
    },
    delModal({state, commit}) {
        commit('modal', null);
    },
    setOnline({commit}, online) {
        commit('online', online);
    },
};

export default new Vuex.Store({
    state,
    getters,
    mutations,
    actions,
    modules: {
        janus,
        sip,
        textroom,
        videoroom,
        notification,
        call: moduleCall,
        task: moduleTask,
    },
});
