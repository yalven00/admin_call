import {
    SET_ENABLE,

    SESSION,

    OPEN_WINDOW,
    OPEN_CALL_BOX,
    UPDATE_CALL_ID,

    CLOSE_WINDOW,
    CLOSE_CALL_BOX,

    OUTCOMING_REQUEST,
    OUTCOMING_CONNECTED,
    OUTCOMING_RESPONSE,
    OUTCOMING_END,
    OUTCOMING_FAIL,

    INCOMING_REQUEST,
    INCOMING_RESPONSE,
    INCOMING_END,
    INCOMING_FAIL,

    RESET_DETAIL, CALL_MODE,

    CALL_NUMBER,

    UPDATE_STREAM_AUDIO,
    UPDATE_STREAM_LOCAL,
    ADD_STREAM_REMOTE,
    DEL_STREAM_REMOTE,
    
    ADD_CALLER,
    CLEAR_CALLERS,
} from './types';

import JsSIPService from "@/services/JsSIP.service";
import {CallService, CallError} from "@/services/Call.service";
import moment from 'moment';

let audio = null;

const callOptions = {
    'pcConfig': {
        hackStripTcp: true, // Важно для хрома, чтоб он не тупил при звонке
        rtcpMuxPolicy: 'negotiate', // Важно для хрома, чтоб работал multiplexing. Эту штуку обязательно нужно включить на астере.
        'iceServers': [
            {
                'urls': [
                    'stun:stun.l.google.com:19302'
                ]
            }
        ],
        'iceTransportPolicy': 'all',
    },
    'sessionTimersExpires': 120,
    'mediaConstraints': {
        'audio': true,
        'video': true
    },
    'rtcOfferConstraints': {
        'offerToReceiveAudio': true,
        'offerToReceiveVideo': true
    }
};

export default {
    async setEnableCall({commit}, {enabled}) {
        commit(SET_ENABLE, {enabled});
    },

    async openCallBox({commit}) {
        commit(OPEN_WINDOW);
        commit(OPEN_CALL_BOX);
    },

    async closeCallBox({commit}) {
        commit(CLOSE_CALL_BOX);
        commit(CLOSE_WINDOW);
        commit(RESET_DETAIL);
    },

    async answer({getters, commit}) {
        const session = getters.session;
        if (session != null) {
            session.answer(callOptions);
        }
    },

    async terminate({getters, commit}) {
        const session = getters.session;
        if (session != null) {
            session.terminate();
        }
    },

    async closeWindow({commit, getters}) {
        try {
            const session = getters.session;
            if (session != null) {
                await session.terminate();
            }
        } catch (error) {
            console.log('closeWindow error');
        }

        commit(CLOSE_CALL_BOX);
        commit(CLOSE_WINDOW);
        commit(RESET_DETAIL);
    },

    //For outcoming call
    async call({commit, dispatch, getters}, payload) {
        const eventHandlers = {
            //Begin Ring
            'progress': (e) => {
                commit(OUTCOMING_CONNECTED);
            },
            //Begin call
            'confirmed': (e) => {
                commit(OUTCOMING_RESPONSE);
            },
            //End call
            'ended': (e) => {
                commit(OUTCOMING_END, {cause: e.cause});
                commit(SESSION, {session: null});
                audio = null;
            },
            //Fail Before call
            'failed': (e) => {
                alert(JSON.stringify(e));
                commit(OUTCOMING_FAIL, {cause: e.cause});
                commit(SESSION, {session: null});
                audio = null;
            }
        };

        try {
            const data = {
                type: 2, //'Call out' - 2 in - 1
                status: 1, //connecting - 1
                startTime: moment().format("YYYY-MM-DD HH:mm:ss")
            };
            const {id} = await CallService.createCall(data);
            commit(UPDATE_CALL_ID, {id});
        } catch (error) {
            if (error instanceof CallError) {
                console.log(`Code ${error.errorCode}: ${error.message}`);
            }
            console.log('Code 500: Internal Server Error');
        }

        const options = callOptions;
        options.eventHandlers = eventHandlers;

        const phone = JsSIPService.getTelephone();
        let session, phoneNumber;

        /*if (payload.matrixChatMembers && payload.caller) {
            const caller = payload.caller;
            let members = Object.keys(payload.matrixChatMembers);
            members = members.filter(u => u !== caller.matrix_user);

            const result = await CallService.getSipNumbersByMatrixIds(members);

            if (members.length === 1 && Object.keys(result).length === 1) {
                phoneNumber = Object.values(result)[0];
                commit(CALL_MODE, 1);
            } else {
                phoneNumber = '3000'; //звоним в конфу
                commit(CALL_MODE, 2);
            }
        } else {
            phoneNumber = payload.phone.toString();
        }*/
        
        phoneNumber = payload.phone.toString();

        commit(CALL_MODE, 2);

        commit(CALL_NUMBER, phoneNumber);
        console.log('!!!stream phoneNumber', phoneNumber);

        session = phone.call(phoneNumber, options);

        const callerUser = {
            name_surname : 'Звонок' //брать из базы
        }

        commit(OUTCOMING_REQUEST, {callerUser});

        await dispatch('openCallBox');

        session.on('connecting', (e) => {
            //JsSIPService.mute(session, {video: true}); //Перед ответом выключаем видео чтобы оно не показывалось удаленному п
            //commit(SESSION, {session});
        });

        session.on('confirmed', () => {
			let streams = session.connection.getLocalStreams();
            console.log('!!!stream session', session);
            console.log('!!!stream local', streams[0]);
            commit(UPDATE_STREAM_LOCAL, {stream: streams[0]});
            JsSIPService.mute(session, {video: true});
		});

        session.connection.ontrack = function (event) {
            if (event.transceiver.direction == 'recvonly' && event.track.readyState != 'ended') {
                console.log('!!!stream remote', event);
                let label = event.target.remoteDescription.sdp.split('\r\n').findLast(s => s.startsWith('a=label:'));
                console.log('!!!label ontrack', label);
                console.log('!!!stream label', label);
                console.log('!!!stream callers', getters.callers);
                console.log('!!!stream caller ' + label, getters.callers[label]);
                commit(ADD_STREAM_REMOTE, {stream: Object.assign(event.streams[0], {label: label ? label.substring(8) : null})});
                event.track.onended = () => {
                    console.log('onremovestream: ' + event.streams[0].id);
                    commit(DEL_STREAM_REMOTE, {stream: event.streams[0]});
                };
            } else if (event.transceiver.direction == 'sendrecv' && event.track.kind == 'audio') {
                commit(UPDATE_STREAM_AUDIO, {stream: event.streams[0]});
            }
            console.log('ontrack: ' + event.track.kind + ' - ' + event.track.id +
                        ' stream ' + event.streams[0].id);
            console.log('ontrack event: ', event);
        };

        //console.log('session: ', session);
        session.connection.onremovestream = function (event) {
			console.log('onremovestream: ' + event.stream.id);
            commit(DEL_STREAM_REMOTE, {stream: event.stream});
		};

        commit(SESSION, {session});


    },

    // Входящий звонок
    async incomingRequest({commit, dispatch, getters}, {session}) {

        const startTime = moment().format("YYYY-MM-DD HH:mm:ss");

        let ringTime = 0;
        const ringTimer = setInterval(() => {
            ringTime++;
        }, 1000);

        const phone = session._remote_identity.uri.user
        const callerUser = await CallService.getIncomingCallInfo(phone)

        commit(INCOMING_REQUEST, {callerUser});

        await dispatch('openCallBox');

        session.on('ended', (e) => {
            commit(SESSION, {session: null});
            commit(INCOMING_END, {cause: e.cause});
            audio = null;
        });

        session.on('confirmed', async (e) => {
            audio = document.createElement('audio');
            audio.autoplay = true;
            audio.srcObject = session.connection.getRemoteStreams()[0];

            clearInterval(ringTimer);

            // Only incoming call, we can get time from session
            const data = {
                type: 1,
                status: 2,
                startTime: startTime,
                ringTime: ringTime,
            };

            const {id} = await CallService.createCall(data);
            commit(UPDATE_CALL_ID, {id});

            commit(INCOMING_RESPONSE)

            //JsSIPService.mute(session, {video: true}); //Перед ответом выключаем видео
        });

        session.on('failed', (e) => {
            commit(INCOMING_FAIL, {cause: e.cause});
            commit(SESSION, {session: null});
        });

        commit(SESSION, {session});
    },

    async updateCall({getters, commit}, payload) {
        const callInfo = {
            callId: getters.callId,
            ...payload
        };

        try {
            await CallService.updateCall(callInfo);
        } catch (error) {

            console.log(`Code ${error}`);

            if (error instanceof CallError) {
            }

            console.log('Code 500: Internal Server Error');
        }
    },

    async addCaller({getters, commit}, payload) {
        commit(ADD_CALLER, {label: payload?.label, caller: payload?.caller});
    },

    async clearCallers({getters, commit}, payload) {
        commit(CLEAR_CALLERS);
    },
};
