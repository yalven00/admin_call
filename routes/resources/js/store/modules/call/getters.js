export default  {
    enabled: (state) => {
        return state.enabled
    },

    session: (state) => {
        return state.session
    },

    windowOpen: (state) => {
        return state.windowOpen
    },

    callBox: (state) => {
        return state.callBox
    },

    calling: (state) => {
        return state.calling
    },

    callMode: (state) => {
        return state.callMode
    },

    callNumber: (state) => {
        return state.callNumber
    },

    ring: (state) => {
        return state.ring
    },

    step: (state) => {
        return state.step
    },

    callerUser: (state) => {
        return state.callerUser
    },

    error: (state) => {
        return state.error
    },

    callId: (state) => {
        return state.callId
    },

    callUpdating: (state) => {
        return state.callUpdating
    },

    requestType: (state) => {
        return state.requestType
    },

    streamAudio: (state) => {
        return state.streamAudio
    },

    streamLocal: (state) => {
        return state.streamLocal
    },

    streamRemote: (state) => {
        return state.streamRemote
    },

    callers: (state) => {
        return state.callers
    },
}
