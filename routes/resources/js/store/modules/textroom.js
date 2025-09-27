const state = () => ({
    datasend: '',
    message: {},
})

const getters = {
    datasend: (state) => {
        return state.datasend
    },
    message: (state) => {
        return state.message
    },
}

const mutations = {
    datasend: (state, val) => {
        state.datasend = val
    },
    message: (state, val) => {
        state.message = val
    },
}

const actions = {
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