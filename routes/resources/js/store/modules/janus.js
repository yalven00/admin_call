const state = () => ({
    status: 0,
    statusName: '',
    connect: null,
    error: null,
    statuses: {
        0: 'not started',
        1: 'start of initialization',
        2: 'initiated',
        3: 'connection start',
        4: 'connected',
    }
})

const getters = {
    connect: (state) => {
        return state.connect
    },
    status: (state) => {
        return state.status
    },
    error: (state) => {
        return state.error
    },
    statusName: (state) => {
        return state.statusName
    },
    statuses: (state) => {
        return state.statuses
    },
}

const mutations = {
    connect: (state, c) => {
        state.connect = c
    },
    status: (state, s) => {
        state.status = s
    },
    statusName: (state, sn) => {
        state.statusName = sn
    },
    error: (state, e) => {
        state.error = e
    },
}

const actions = {
    setConnect ({ commit }, connect) {
        commit('connect', connect)
    },
    setStatus ({ state, commit }, status) {
        commit('status', status)
        commit('statusName', state.statuses[status])
    },
    setStatusName ({ commit }, statusName) {
        commit('statusName', statusName)
    },
    setError ({ commit }, error) {
        commit('error', error)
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