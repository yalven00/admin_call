import {
    SET_ENABLE,

    SESSION,

    OPEN_WINDOW,
    OPEN_CALL_BOX,

    CLOSE_WINDOW,
    CLOSE_CALL_BOX,

    UPDATE_CALL_ID,
    CALL_MODE,
    CALL_NUMBER,
    CALL_UPDATING_REQUEST,
    UPDATE_ORDER_CONTENT,

    OUTCOMING_REQUEST,
    OUTCOMING_CONNECTED,
    OUTCOMING_RESPONSE,
    OUTCOMING_END,
    OUTCOMING_FAIL,

    INCOMING_REQUEST,
    INCOMING_RESPONSE,
    INCOMING_END,
    INCOMING_FAIL,

    RESET_DETAIL,

    UPDATE_STREAM_AUDIO,
    UPDATE_STREAM_LOCAL,
    ADD_STREAM_REMOTE,
    DEL_STREAM_REMOTE,

    ADD_CALLER,
    CLEAR_CALLERS,
} from './types';

export default {
    [SET_ENABLE](state, {enabled}) {
        state.enabled = enabled;
    },

    [SESSION](state, {session}) {
        state.session = session;
    },

    [OPEN_WINDOW](state) {
        state.windowOpen = true;
    },
    [OPEN_CALL_BOX](state) {
        state.callBox = true;
    },

    [CLOSE_WINDOW](state) {
        state.windowOpen = false;
    },
    [CLOSE_CALL_BOX](state) {
        state.callBox = false;
    },

    [UPDATE_CALL_ID](state, {id}) {
        state.callId = id;
    },
    [CALL_UPDATING_REQUEST](state, {requesting}) {
        state.callUpdating = requesting;
    },

    [UPDATE_ORDER_CONTENT](state, result) {
        state.customerOrderResult = result;
    },

    //FOR OUTCOMING CALLING
    [OUTCOMING_REQUEST](state, {callerUser}) {
        state.requestType = 'outcoming';
        // state.ring = true
        state.step = 'connecting';

        state.calling = true;
        state.callerUser = callerUser;
    },
    [OUTCOMING_CONNECTED](state) {
        state.step = 'progress';
    },

    [CALL_MODE](state, callMode) {
        state.callMode = callMode;
    },

    [CALL_NUMBER](state, callNumber) {
        state.callNumber = callNumber;
    },

    [OUTCOMING_RESPONSE](state) {
        state.calling = true;
        state.ring = false;
        state.error = '';
        state.step = 'client confirmed';
    },
    [OUTCOMING_END](state, {cause}) {
        state.calling = false;
        state.ring = false;
        state.error = cause;
        state.step = 'ended';

        state.windowOpen = false;//!!!
        state.callBox = false;//!!!
    },
    [OUTCOMING_FAIL](state, {cause}) {
        state.calling = false;
        state.ring = false;
        state.error = cause;
        state.step = 'outcoming failed';

        state.windowOpen = false
        state.callBox = false
    },

    //FOR INCOMING CALLING
    [INCOMING_REQUEST](state, {callerUser}) {
        state.requestType = 'incoming';
        state.ring = true;
        state.step = 'progress';
        state.callerUser = callerUser;
    },
    [INCOMING_RESPONSE](state, ) {
        state.calling = true;
        state.ring = false;
        state.error = '';
        state.step = 'user confirmed';
    },
    [INCOMING_END](state, {cause}) {
        state.calling = false;
        state.ring = false;
        state.error = cause;
        state.step = 'ended';

        state.windowOpen = false
        state.callBox = false

    },
    [INCOMING_FAIL](state, {cause}) {
        state.calling = false;
        state.ring = false;
        state.error = cause;
        state.step = 'incoming failed';
        state.windowOpen = false;
        state.callBox = false;
    },

    [RESET_DETAIL](state) {
        state.error = '';
        state.step = 'reset';
        state.requestType = '';

        state.session = null; //!!
        state.callId = null;
    },

    [UPDATE_STREAM_AUDIO](state, {stream}) {
        state.streamAudio = stream;
    },

    [UPDATE_STREAM_LOCAL](state, {stream}) {
        state.streamLocal = stream;
    },

    [ADD_STREAM_REMOTE](state, {stream}) {
        state.streamRemote = state.streamRemote.filter(s => s.id != stream.id);
        state.streamRemote.push(stream);
    },

    [DEL_STREAM_REMOTE](state, {stream}) {
        state.streamRemote = state.streamRemote.filter(s => s.id != stream.id);
    },

    [ADD_CALLER](state, {label, caller}) {
        let callers = Object.assign({}, state.callers);
        callers[label] = caller;
        state.callers = callers;
    },

    [CLEAR_CALLERS](state) {
        state.callers = {};
    },
};
