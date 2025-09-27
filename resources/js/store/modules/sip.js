const state = () => ({
    callPhone: '',

    failedValidation: null,

    handle: null,
    localTracks: {},
    localVideos: 0,
    remoteTracks: {},
    remoteVideos: 0,
    registered: false,
    masterId: null,
    incoming: null,
    incomingCalls: {},
    incomingCallsList: [],
    online: false,
    incomingUsers: {},

    handset: '',

    triggers: {
        sipDoCall: null,
        checkPhone: null,
        sipAnswer: null,
    },
})

const getters = {
    callPhone: (state) => {
        return state.callPhone
    },
    failedValidation: (state) => {
        return state.failedValidation
    },
    incomingCallsList: (state) => {
        return state.incomingCallsList
    },
    incomingUsers: (state) => {
        return state.incomingUsers
    },
    incomingCalls: (state) => {
        return state.incomingCalls
    },
    handset: (state) => {
        return state.handset
    },

    sipDoCall: (state) => {
        return state.triggers.sipDoCall
    },
    checkPhone: (state) => {
        return state.triggers.checkPhone
    },
    sipAnswer: (state) => {
        return state.triggers.sipAnswer
    },
}

const mutations = {
    callPhone: (state, p) => {
        state.callPhone = p
    },
    failedValidation: (state, val) => {
        state.failedValidation = val
    },
    handset: (state, val) => {
        state.handset = val
    },
    incomingCallsList: (state, val) => {
        state.incomingCallsList = val
    },


    sipDoCall: (state, val) => {
        state.triggers.sipDoCall = val
    },
    checkPhone: (state, val) => {
        state.triggers.checkPhone = val
    },
    sipAnswer: (state, val) => {
        state.triggers.sipAnswer = val
    },
}

const actions = {
    checkPhone({ state, commit }) {
        commit('checkPhone', !state.triggers.checkPhone)
    },
    sipDoCall({ state, commit }) {
        commit('sipDoCall', !state.triggers.sipDoCall)
    },
    sipAnswer({ state, commit }, incomingCall) {
        commit('sipAnswer', incomingCall)
    },
}

const computed = {
    /*statusName () {
      return state.statuses[state.status]
    }*/
}

export default {
    namespaced: true,
    state,
    getters,
    mutations,
    actions,
    computed,
}