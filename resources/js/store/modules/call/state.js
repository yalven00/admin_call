
export default function initialState() {

    return {
        enabled: false,

        windowOpen: false,
        callBox: false,
        session: null,
        requestType: '',

        calling: false,
        ring: false,
        step: 'rest',
        error: '',

        callUpdating: false,
        callId: null,
        callMode: 1,
        callNumber: null,
        callerUser: null, //income caller user

        streamAudio: null,
        streamLocal: null,
        streamRemote: [],

        callers: {},
    }
}
