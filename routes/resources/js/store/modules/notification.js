const state = () => ({
    list: [],
    online: {},
})

const getters = {
    list: (state) => {
        return state.list
    },
    online: (state) => {
        return state.online
    },
}

const mutations = {
    set: (state, val) => {
        state.list = val
    },
    add: (state, val) => {
        state.list.push(val)
    },
    update: (state, {key, val}) => {
        state.list.splice(key, 1, val);
    },
    del: (state, key) => {
        state.list.splice(key, 1);
    },
    online: (state, val) => {
        state.online = val
    },
}

const actions = {
    set ({ commit }, list) {
        commit('set', list)
    },
    add ({ commit }, val) {
        commit('add', val)
    },
    update ({ commit }, {key, val}) {
        commit('update', {key, val})
    },
    del ({ commit }, key) {
        commit('del', key)
    },
    setOnline ({ commit }, online) {
        commit('online', online)
    },
}

const computed = {
}

export default {
    namespaced: true,
    state,
    getters,
    mutations,
    actions,
    computed,
}