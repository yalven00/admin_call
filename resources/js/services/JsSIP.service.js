import Vue from 'vue';
import JsSIP from 'jssip'
import store from '@/store/index'

// const wsUri = process.env.VUE_APP_JSSIP_WSS_URI
// const wsUser = process.env.VUE_APP_JSSIP_USER

const wsUri = `wss://${location.hostname}:8089/ws` // to params

JsSIP.debug.enable('JsSIP:*');
//JsSIP.debug.disable();

let isDisconnected = true

const JsSIPService = {
    socket: new JsSIP.WebSocketInterface(wsUri),
    telephone: null,
    configuration: null,

    setTelephone({user, password, display_name}) {
        this.configuration = {
            sockets: [this.socket],
            uri: user,
            password: password,
            name: user + 100000,
            id: user + 100000000,
            display_name: display_name,
        }

        this.telephone = new JsSIP.UA(this.configuration)

        this.telephone.on('registered', function (e) {
            store.dispatch('call/setEnableCall', {enabled: true})
            // navigator.mediaDevices.getUserMedia({audio: true, video: true})
            isDisconnected = false
        })

        this.telephone.on('registrationFailed', function (e) {
        })

        this.telephone.on('disconnected', function (e) {
            if (!isDisconnected) {
                store.dispatch('call/setEnableCall', {enabled: false})
            }
            isDisconnected = true
        })

        this.telephone.on('newRTCSession', function (data) {
            const session = data.session

            console.log('!!!session', session);
            console.log('!!!newRTCSession', data);

            session.on('reinvite', function (request) {
                console.log('!!!reinvite', request);
                let callers = store.getters['call/callers'];
                let msid = null;
                request.request.body.split('\r\n').forEach(row => {
                    if (row.startsWith('a=msid:')) {
                        msid = row;
                    } else if (row.startsWith('a=label:')) {
                        let label = row.split(':')[1];
                        let stream = msid.split(':')[1].split(' ');
                        if (!callers?.[label]) {
                            callers[label] = {stream: stream[0], track: stream[1]};
                            /*Vue.api.call.getParticipant(label).then(res => {
                                callers[label] = res.data;
                                callers[label]['stream'] = stream[0];
                                callers[label]['track'] = stream[1];
                                store.dispatch('call/addCaller', {label, caller: callers[label]});
                                console.log('!!!callers', store.getters['call/callers']);
                            });*/
                        }
                    }
                });
                
                Vue.api.call.getParticipants(store.getters['call/callNumber']).then(res => {
                    res.data.forEach(p => {
                        if (callers?.[p.id]) {
                            callers[p.id].name = p.name;
                            store.dispatch('call/addCaller', {label: p.id, caller: callers[p.id]});
                            console.log('!!!callers', store.getters['call/callers']);
                        }
                    });
                });
            })

            if (session.direction === 'incoming') {
                if (!store.getters['call/calling']) {
                    store.dispatch('call/incomingRequest', {session})
                }
            }

        });

        this.telephone.on('newMessage', (data) => {
            console.log('!!!newMessage', data);
            let message = null;
            try {
                message = JSON.parse(data.request.body);
            } catch (e) {
                message = null;
            }
            if (message?.channels) {
                message.channels.forEach((channel) => {
                    store.dispatch('call/addCaller', {label: channel.id, caller: channel.caller})
                    console.log('!!!channel', channel.id, channel.caller);
                    //this.telephone.set('display_name', '!!!qqqwwweee')
                });
            }
        });

        this.telephone.start()
    },

    getTelephone() {
        return this.telephone
    },

    disconnect() {
        if (this.telephone !== null) {
            this.telephone.stop()
            this.telephone.unregister()
            this.telephone = null
        }
    },

    mute(session, options) {
        if (!session) {
            return;
        }
        let current = session.isMuted();
        if (options?.audio) {
            if (current.audio) {
                session.unmute({audio: true});
            } else {
                session.mute({audio: true});
            }
        }
        if (options?.video) {
            if (current.video) {
                session.unmute({video: true});
            } else {
                session.mute({video: true});
            }
        }
    },
}

export default JsSIPService
