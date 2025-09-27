const state = () => ({
    localTracksList: [],
    remoteTracksList: [],
    onlyAudio: false,
})

const getters = {
    localTracksList: (state) => {
        return state.localTracksList
    },
    remoteTracksList: (state) => {
        return state.remoteTracksList
    },
    onlyAudio: (state) => {
        return state.onlyAudio
    },
}

const mutations = {
    localTracksList: (state, val) => {
        state.localTracksList = val
    },
    remoteTracksList: (state, val) => {
        state.remoteTracksList = val
    },
    onlyAudio: (state, val) => {
        state.onlyAudio = val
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