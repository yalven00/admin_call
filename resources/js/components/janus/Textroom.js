import { Janus } from 'janus-gateway';
import { mapGetters } from 'vuex'
export default {
    data: () => ({
        event: '',
        handle: null,
        username: "operator-"+Janus.randomString(12),
        opaqueId: "textroom-"+Janus.randomString(12),
        //roomName: 'public',
        roomNames: {},
        myid: Janus.randomString(12),
        participants: {},
        participantsList: [],
        transactions: {},
        //datasend: '',
        participantsDatasend: {},
        rooms: {},
        postApiUrl: 'chat/log',
    }),
    computed: {
        ...mapGetters('janus', {
            connect: 'connect',
        }),
        datasend: {
            get () {
                return this.$store.state.textroom.datasend
            },
            set (value) {
                this.$store.commit('textroom/datasend', value)
            }
        },
        message: {
            get () {
                return this.$store.state.textroom.message
            },
            set (value) {
                this.$store.commit('textroom/message', value)
            }
        },
    },
    methods: {
        trAttachPlugin() {
            let that = this;
            this.connect.attach(
                {
                    plugin: "janus.plugin.textroom",
					opaqueId: that.opaqueId,
                    success: function(pluginHandle) {
                        that.handle = pluginHandle;
                        Janus.log("Plugin attached! (" + that.handle.getPlugin() + ", id=" + that.handle.getId() + ")");
                        // Setup the DataChannel
                        var body = { request: "setup" };
                        Janus.debug("Sending message:", body);
                        that.handle.send({ message: body });
                    },
                    error: function(error) {
                        console.error("  -- Error attaching plugin...", error);
                        that.setError("Error attaching plugin... " + error);
                    },
                    iceState: function(state) {
                        Janus.log("ICE state changed to " + state);
                    },
                    mediaState: function(medium, on) {
                        Janus.log("Janus " + (on ? "started" : "stopped") + " receiving our " + medium);
                    },
                    webrtcState: function(on) {
                        Janus.log("Janus says our WebRTC PeerConnection is " + (on ? "up" : "down") + " now");
                    },
                    onmessage: function(msg, jsep) {
                        Janus.debug(" ::: Got a message :::", msg);
                        if (msg["error"]) {
                            that.setError(msg["error"]);
                        }
                        if (jsep) {
                            // Answer
                            that.handle.createAnswer(
                                {
                                    jsep: jsep,
                                    media: { audio: false, video: false, data: true },	// We only use datachannels
                                    success: function(jsep) {
                                        Janus.debug("Got SDP!", jsep);
                                        var body = { request: "ack" };
                                        that.handle.send({ message: body, jsep: jsep });
                                    },
                                    error: function(error) {
                                        Janus.error("WebRTC error:", error);
                                        that.setError("WebRTC error... " + error.message);
                                    }
                                });
                        }
                    },
                    ondataopen: function(data) {
                        Janus.log("The DataChannel is available!");
                        // Prompt for a display name to join the default room
                        that.event = 'ondataopen';
                        that.trRegister();
                    },
                    ondata: function(data) {
                        Janus.debug("We got data from the DataChannel!", data);
                        //~ $('#datarecv').val(data);
                        var json = JSON.parse(data);
                        var transaction = json["transaction"];
                        if (that.transactions[transaction]) {
                            // Someone was waiting for this
                            that.transactions[transaction](json);
                            delete that.transactions[transaction];
                            return;
                        }
                        var what = json["textroom"];
                        //var msg = that.$helpers.escapeXmlTags(json["text"]);
                        var msg = json["text"];
                        if (what === "message") {
                            // Incoming message: public or private?
                            //var msg = that.$helpers.escapeXmlTags(json["text"]);
                            var from = json["from"];
                            var dateString = that.$helpers.parseTime(json["date"]);
                            var whisper = json["whisper"];
                            var sender = that.participants[from] ? that.participants[from] : that.$helpers.escapeXmlTags(json["display"]);
                            if (whisper === true) {
                                // Private message
                                that.$emit('newMessage', {
                                    color: 'purple',
                                    datetime: dateString,
                                    message: msg,
                                    from: '[whisper from ' + sender + ']',
                                });
                                that.trScrollChat(that.roomNames[json["room"]]);
                            } else {
                                // Public message
                                that.$emit('newMessage', {
                                    color: '',
                                    datetime: dateString,
                                    message: msg,
                                    from: sender,
                                });
                                that.trScrollChat(that.roomNames[json["room"]]);
                            }
                        } else if (what === "announcement") {
                            // Room announcement
                            //var msg = that.$helpers.escapeXmlTags(json["text"]);
                            var dateString = that.$helpers.parseTime(json["date"]);
                            that.$emit('newMessage', {
                                color: 'purple',
                                datetime: dateString,
                                from: '<i>' + msg + '</i>',
                            });
                            that.trScrollChat(that.roomNames[json["room"]]);
                        } else if (what === "join") {
                            // Somebody joined
                            var username = json["username"];
                            var display = json["display"];
                            that.$set(that.participants, username, that.$helpers.escapeXmlTags(display ? display : username));
                            if (username !== that.myid && that.participantsList.filter(participant => participant == username).length === 0) {
                                // Add to the participants list
                                that.trJoinRoom(that.trGetRoomName(username));
                                that.participantsList.push(username);
                            }
                            that.$emit('newMessage', {
                                color: 'green',
                                datetime: that.$helpers.parseTime(),
                                from: '<i>' + that.participants[username] + ' joined</i>',
                            });
                            that.trScrollChat(that.roomNames[json["room"]]);
                        } else if (what === "leave") {
                            // Somebody left
                            var username = json["username"];
                            var when = new Date();
                            that.$emit('newMessage', {
                                color: 'green',
                                datetime: that.$helpers.parseTime(),
                                from: '<i>' + that.participants[username] + ' left</i>',
                            });
                            that.trScrollChat(that.roomNames[json["room"]]);
                            that.$delete(that.participants, username);
                            that.participantsList = that.participantsList.filter(participant => participant != username);
                        } else if (what === "kicked") {
                            // Somebody was kicked
                            var username = json["username"];
                            var when = new Date();
                            that.$emit('newMessage', {
                                color: 'green',
                                datetime: that.$helpers.parseTime(),
                                from: '<i>' + that.participants[username] + ' was kicked from the room</i>',
                            });
                            that.trScrollChat(that.roomNames[json["room"]]);
                            that.$delete(that.participants, username);
                            that.participantsList = that.participantsList.filter(participant => participant != username);
                            if (username === that.myid) {
                                that.setError("You have been kicked from the room");
                                window.location.reload();
                            }
                        } /*else if (what === "destroyed") {
                            if (json["room"] !== that.room)
                                return;
                            // Room was destroyed, goodbye!
                            Janus.warn("The room has been destroyed!");
                            that.setError("The room has been destroyed");
                            window.location.reload();
                        }*/
                    },
                    oncleanup: function() {
                        Janus.log(" ::: Got a cleanup notification :::");
                    }
                }
            );
        },
        trCreateRoom(success = function() {}) {
            let that = this;

            if (that.rooms[that.roomName] == undefined) {
                that.axios.post('/chat/room?code=' + that.roomName)
                    .then(response => {
                        let chatroom = response.data;
                        let transaction = Janus.randomString(12);
                        that.transactions[transaction] = function(response) {
                            let rm = response.list.filter(room => room.room == chatroom.id);
                            if (rm.length > 0) {
                                that.handle.data({
                                    text: JSON.stringify({
                                        textroom: "edit",
                                        room: chatroom.id,
                                        new_description: chatroom.code,
                                        //secret: "adminpwd",
                                        transaction: Janus.randomString(12),
                                        post: process.env.MIX_APP_URL + "/api/" + (that.postUrl || that.postApiUrl)
                                    })
                                });
                                that.$set(that.rooms, that.roomName, {
                                    id: chatroom.id,
                                    created: true,
                                    joined: false,
                                    messages: [],
                                });
                                success();
                            } else {
                                that.handle.data({
                                    text: JSON.stringify({
                                        textroom: "create",
                                        room: chatroom.id,
                                        description: chatroom.code,
                                        //secret: "adminpwd",
                                        transaction: Janus.randomString(12),
                                        post: process.env.MIX_APP_URL + "/api/" + (that.postUrl || that.postApiUrl)
                                    }),
                                    error: function(reason) {
                                        that.handle.data({
                                            text: JSON.stringify({
                                                textroom: "edit",
                                                room: chatroom.id,
                                                new_description: chatroom.code,
                                                //secret: "adminpwd",
                                                transaction: Janus.randomString(12),
                                                post: process.env.MIX_APP_URL + "/api/" + (that.postUrl || that.postApiUrl)
                                            })
                                        });
                                    },
                                    success: function() {
                                        that.$set(that.rooms, that.roomName, {
                                            id: chatroom.id,
                                            created: true,
                                            joined: false,
                                            messages: [],
                                        });
                                        success();
                                    },
                                });
                            }
                        }
                        that.handle.data({
                            text: JSON.stringify({
                                textroom: "list",
                                transaction,
                            }),
                            error: function(reason) {
                            },
                            success: function() {
                            },
                        });
                    });
            } else {
                success();
            }
        },
        trJoinRoom() {
            let that = this;

            that.trCreateRoom(function() {
                //that.axios.post('/chat/room?code=' + that.roomName)
                that.roomNames[that.rooms[that.roomName].id] = that.roomName;
                if (!that.rooms[that.roomName].joined) {
                    
                    var register = {
                        textroom: "join",
                        transaction: Janus.randomString(12),
                        room: that.rooms[that.roomName].id,
                        username: that.myid,
                        display: that.username,
                    };
                    
                    that.username = that.$helpers.escapeXmlTags(that.username);
                    that.transactions[register.transaction] = function(response) {
                        if (response["textroom"] === "error") {
                            // Something went wrong
                            if (response["error_code"] === 417) {
                                // This is a "no such room" error: give a more meaningful description
                                that.setError(
                                    "<p>Apparently room <code>" + that.rooms[that.roomName].id + "</code> (the one this demo uses as a test room) " +
                                    "does not exist...</p><p>Do you have an updated <code>janus.plugin.jcfg</code> " +
                                    "configuration file? If not, make sure you copy the details of room <code>" + that.rooms[that.roomName].id + "</code> " +
                                    "from that sample in your current configuration file, then restart Janus and try again."
                                );
                            } else {
                                that.setError(response["error"]);
                            }
                            return;
                        }
                        // We're in
                        // Any participants already in?
                        //console.log("Participants:", response.participants);
                        that.rooms[that.roomName].joined = true;
                        if (response.participants && response.participants.length > 0) {
                            for (var i in response.participants) {
                                var p = response.participants[i];
                                that.$set(that.participants, p.username, that.$helpers.escapeXmlTags(p.display ? p.display : p.username));
                                if (p.username !== that.myid && that.participantsList.filter(username => username == p.username).length === 0) {
                                    // Add to the participants list
                                    that.trJoinRoom(that.trGetRoomName(p.username));
                                    that.participantsList.push(p.username);
                                }
                            }
                        }
                    };
                    //that.trLoadMessages(roomName);
                    let userTimerId = setInterval(() => {
                        if (that.$root.user != undefined) {

                            that.username = that.myid = JSON.stringify({id: that.$root.user.id, session_id: that.$root.user.session_id});

                            //that.myid = that.$root.user.name; //заменить на id
                            //that.username = that.$root.user.name; //заменить на id

                            
                            register.username = that.myid;
                            register.display = that.$root.user.name;
                            that.handle.data({
                                text: JSON.stringify(register),
                                error: function(reason) {
                                    that.setError(reason);
                                }
                            });

                            clearInterval(userTimerId);
                        }
                    }, 500);
                }
            });
        },
        trRegister() {
            let that = this;
            that.trJoinRoom(that.roomName);
        },
        trLoadMessages(url = '/chat/list?page=1') {
            let that = this;
            that.axios.get(url + '&sortBy[]=created_at&sortDesc[]=true&code=' + that.roomName)
                .then(response => {
                    for (var i = 0; i < response.data.data.length; i++) {
                        let chatMessage = response.data.data[i];
                        that.rooms[that.roomName].messages.unshift({
                            color: chatMessage.color,
                            datetime: that.$helpers.parseTime(chatMessage.created_at),
                            message: chatMessage.message,
                            from: chatMessage.name,
                        });
                    }
                    if (response.data.next_page_url != null) {
                        that.trLoadMessages(that.roomName, response.data.next_page_url);
                    }
                }).finally(() => {
                    that.trScrollChat(that.roomName);
                });
        },
        trSendPrivateMsg () {
            let that = this;
            var data = that.participantsDatasend[username];
            if (data === "") {
                that.setError('Insert a message to send on the DataChannel');
                return;
            }
            var message = {
                textroom: "message",
                transaction: Janus.randomString(12),
                room: that.rooms[that.roomName].id,
                //to: username,
                text: data
            };
            that.handle.data({
                text: JSON.stringify(message),
                error: function(reason) { that.setError(reason); },
                success: function() {
                    that.rooms[that.roomName].messages.push({
                        color: 'purple',
                        datetime: that.$helpers.parseTime(),
                        message: that.$helpers.escapeXmlTags(data),
                        from: '[whisper from ' + that.username + ']',
                    });
                    that.trScrollChat(that.roomName);
                    that.participantsDatasend[username] = '';
                }
            });
        },
        sendData(data = {}, to = null) {
            if (Object.keys(data).length != 0) {
                data.external_id = this.$helpers.getSessionId(this.$root.user.session_id);
                this.trSendMsg(JSON.stringify(data), to);
            }
        },
        trSendMsg(data = '', to = null) {
            let that = this;
            if(data === "") {
                that.setError('Insert a message to send on the DataChannel');
                return;
            }
            var message = {
                textroom: "message",
                transaction: Janus.randomString(12),
                room: that.rooms[that.roomName].id,
                text: data,
            };
            if (!!to && Array.isArray(to)) {
                message.tos = to;
            }
            else if (!!to) {
                message.to = to;
            }
            // Note: messages are always acknowledged by default. This means that you'll
            // always receive a confirmation back that the message has been received by the
            // server and forwarded to the recipients. If you do not want this to happen,
            // just add an ack:false property to the message above, and server won't send
            // you a response (meaning you just have to hope it succeeded).
            that.handle.data({
                text: JSON.stringify(message),
                error: function(reason) { that.setError(reason); },
                success: function() {
                    //bus.$emit('textroom-message', message);
                }
            });
        },
        trSysMsg(message = '') {
            let that = this;
            var data = message;
            var message = {
                textroom: "message",
                transaction: Janus.randomString(12),
                room: that.rooms[that.roomName].id,
                text: data,
            };
            // Note: messages are always acknowledged by default. This means that you'll
            // always receive a confirmation back that the message has been received by the
            // server and forwarded to the recipients. If you do not want this to happen,
            // just add an ack:false property to the message above, and server won't send
            // you a response (meaning you just have to hope it succeeded).
            that.handle.data({
                text: JSON.stringify(message),
                error: function(reason) { that.setError(reason); },
                success: function() { /**/ }
            });
        },
        trScrollChat() {
            /*let that = this;
            setTimeout(() => {
                if (document.getElementById('chatroom_' + that.roomName)) {
                    document.getElementById('chatroom_' + that.roomName).scrollTop = document.getElementById('chatroom_' + that.roomName)?.scrollHeight;
                }
            }, 500);*/
        },
        trGetRoomName(username = '') {
            return 'private_' + [username, this.username].sort().join('_');
        },
        trLeaveRoom() {
            let that = this;
            var message = {
                textroom: "leave",
                transaction: Janus.randomString(12),
                room: that.rooms[that.roomName].id,
            };
            console.log(message);
            that.handle.data({
                text: JSON.stringify(message),
                error: function(reason) { that.setError(reason); },
                success: function(res) { console.log(res); }
            });
        },
    },
    watch: {
        participants() {
            this.$emit('updateParticipants', this.participants);
        },
    },
}