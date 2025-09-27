import { Janus } from 'janus-gateway';
export default {
    data: () => ({
        textroom: {
            event: '',
            handle: null,
            username: "operator-"+Janus.randomString(12),
            opaqueId: "textroom-"+Janus.randomString(12),
            roomName: 'public',
            roomNames: {},
            myid: Janus.randomString(12),
            participants: {},
            participantsList: [],
            transactions: {},
            datasend: '',
            participantsDatasend: {},
            rooms: {},
            publicRooms: ['Отдел продаж', 'Отдел IT'],
        },
    }),
    methods: {
        trAttachPlugin() {
            let that = this;
            this.janus.attach(
                {
                    plugin: "janus.plugin.textroom",
					opaqueId: that.textroom.opaqueId,
                    success: function(pluginHandle) {
                        that.textroom.handle = pluginHandle;
                        Janus.log("Plugin attached! (" + that.textroom.handle.getPlugin() + ", id=" + that.textroom.handle.getId() + ")");
                        // Setup the DataChannel
                        var body = { request: "setup" };
                        Janus.debug("Sending message:", body);
                        that.textroom.handle.send({ message: body });
                    },
                    error: function(error) {
                        console.error("  -- Error attaching plugin...", error);
                        that.onError("Error attaching plugin... " + error);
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
                            that.onError(msg["error"]);
                        }
                        if (jsep) {
                            // Answer
                            that.textroom.handle.createAnswer(
                                {
                                    jsep: jsep,
                                    media: { audio: false, video: false, data: true },	// We only use datachannels
                                    success: function(jsep) {
                                        Janus.debug("Got SDP!", jsep);
                                        var body = { request: "ack" };
                                        that.textroom.handle.send({ message: body, jsep: jsep });
                                    },
                                    error: function(error) {
                                        Janus.error("WebRTC error:", error);
                                        that.onError("WebRTC error... " + error.message);
                                    }
                                });
                        }
                    },
                    ondataopen: function(data) {
                        Janus.log("The DataChannel is available!");
                        // Prompt for a display name to join the default room
                        that.textroom.event = 'ondataopen';
                        that.trRegister();
                    },
                    ondata: function(data) {
                        Janus.debug("We got data from the DataChannel!", data);
                        //~ $('#datarecv').val(data);
                        var json = JSON.parse(data);
                        var transaction = json["transaction"];
                        if (that.textroom.transactions[transaction]) {
                            // Someone was waiting for this
                            that.textroom.transactions[transaction](json);
                            delete that.textroom.transactions[transaction];
                            return;
                        }
                        var what = json["textroom"];
                        if (what === "message") {
                            // Incoming message: public or private?
                            var msg = that.escapeXmlTags(json["text"]);
                            var from = json["from"];
                            var dateString = that.getDateString(json["date"]);
                            var whisper = json["whisper"];
                            var sender = that.textroom.participants[from] ? that.textroom.participants[from] : that.escapeXmlTags(json["display"]);
                            if (whisper === true) {
                                // Private message
                                that.textroom.rooms[that.textroom.roomNames[json["room"]]].messages.push({
                                    color: 'purple',
                                    datetime: dateString,
                                    message: msg,
                                    from: '[whisper from ' + sender + ']',
                                });
                                that.trScrollChat(that.textroom.roomNames[json["room"]]);
                            } else {
                                // Public message
                                that.textroom.rooms[that.textroom.roomNames[json["room"]]].messages.push({
                                    color: '',
                                    datetime: dateString,
                                    message: msg,
                                    from: sender,
                                });
                                that.trScrollChat(that.textroom.roomNames[json["room"]]);
                            }
                        } else if (what === "announcement") {
                            // Room announcement
                            var msg = that.escapeXmlTags(json["text"]);
                            var dateString = that.getDateString(json["date"]);
                            that.textroom.rooms[that.textroom.roomNames[json["room"]]].messages.push({
                                color: 'purple',
                                datetime: dateString,
                                from: '<i>' + msg + '</i>',
                            });
                            that.trScrollChat(that.textroom.roomNames[json["room"]]);
                        } else if (what === "join") {
                            // Somebody joined
                            var username = json["username"];
                            var display = json["display"];
                            that.textroom.participants[username] = that.escapeXmlTags(display ? display : username);
                            if (username !== that.textroom.myid && that.textroom.participantsList.filter(participant => participant == username).length === 0) {
                                // Add to the participants list
                                that.trJoinRoom(that.trGetRoomName(username));
                                that.textroom.participantsList.push(username);
                            }
                            that.textroom.rooms[that.textroom.roomNames[json["room"]]].messages.push({
                                color: 'green',
                                datetime: that.getDateString(),
                                from: '<i>' + that.textroom.participants[username] + ' joined</i>',
                            });
                            that.trScrollChat(that.textroom.roomNames[json["room"]]);
                        } else if (what === "leave") {
                            // Somebody left
                            var username = json["username"];
                            var when = new Date();
                            that.textroom.rooms[that.textroom.roomNames[json["room"]]].messages.push({
                                color: 'green',
                                datetime: that.getDateString(),
                                from: '<i>' + that.textroom.participants[username] + ' left</i>',
                            });
                            that.trScrollChat(that.textroom.roomNames[json["room"]]);
                            delete that.textroom.participants[username];
                            that.textroom.participantsList = that.textroom.participantsList.filter(participant => participant != username);
                        } else if (what === "kicked") {
                            // Somebody was kicked
                            var username = json["username"];
                            var when = new Date();
                            that.textroom.rooms[that.textroom.roomNames[json["room"]]].messages.push({
                                color: 'green',
                                datetime: that.getDateString(),
                                from: '<i>' + that.textroom.participants[username] + ' was kicked from the room</i>',
                            });
                            that.trScrollChat(that.textroom.roomNames[json["room"]]);
                            delete that.textroom.participants[username];
                            that.textroom.participantsList = that.textroom.participantsList.filter(participant => participant != username);
                            if (username === that.textroom.myid) {
                                that.onError("You have been kicked from the room");
                                window.location.reload();
                            }
                        } /*else if (what === "destroyed") {
                            if (json["room"] !== that.textroom.room)
                                return;
                            // Room was destroyed, goodbye!
                            Janus.warn("The room has been destroyed!");
                            that.onError("The room has been destroyed");
                            window.location.reload();
                        }*/
                    },
                    oncleanup: function() {
                        Janus.log(" ::: Got a cleanup notification :::");
                    }
                }
            );
        },
        trCreateRoom(roomName = '', success = function() {}) {
            let that = this;

            if (that.textroom.rooms[roomName] == undefined) {
                let transaction = Janus.randomString(12);
                that.textroom.transactions[transaction] = function(response) {
                    let rm = response.list.filter(room => room.description == roomName);
                    if (rm.length > 0) {
                        that.$set(that.textroom.rooms, roomName, {
                            id: rm[0].room,
                            created: true,
                            joined: false,
                            messages: [],
                        });
                        success();
                    } else {
                        let roomId = Math.max.apply(null, response.list.map(room => room.room)) + 1;
                        that.textroom.handle.data({
                            text: JSON.stringify({
                                textroom: "create",
                                room: roomId,
                                description: roomName,
                                //secret: "adminpwd",
                                transaction: Janus.randomString(12),
                                post: "/api/chat/log"
                            }),
                            error: function(reason) {
                                //that.onError(reason);
                            },
                            success: function() {
                                that.$set(that.textroom.rooms, roomName, {
                                    id: roomId,
                                    created: true,
                                    joined: false,
                                    messages: [],
                                });
                                success();
                            },
                        });
                    }
                }
                that.textroom.handle.data({
                    text: JSON.stringify({
                        textroom: "list",
                        transaction,
                    }),
                    error: function(reason) {
                    },
                    success: function() {
                    },
                });
            } else {
                success();
            }
        },
        trJoinRoom(roomName = '') {
            let that = this;

            that.trCreateRoom(roomName, function() {
                //console.log(roomName, that.textroom.rooms[roomName]);
                that.textroom.roomNames[that.textroom.rooms[roomName].id] = roomName;
                if (!that.textroom.rooms[roomName].joined) {

                    var register = {
                        textroom: "join",
                        transaction: Janus.randomString(12),
                        room: that.textroom.rooms[roomName].id,
                        username: that.textroom.myid,
                        display: that.textroom.username,
                    };
                    
                    that.textroom.username = that.escapeXmlTags(that.textroom.username);
                    that.textroom.transactions[register.transaction] = function(response) {
                        if (response["textroom"] === "error") {
                            // Something went wrong
                            if (response["error_code"] === 417) {
                                // This is a "no such room" error: give a more meaningful description
                                that.onError(
                                    "<p>Apparently room <code>" + that.textroom.rooms[roomName].id + "</code> (the one this demo uses as a test room) " +
                                    "does not exist...</p><p>Do you have an updated <code>janus.plugin.textroom.jcfg</code> " +
                                    "configuration file? If not, make sure you copy the details of room <code>" + that.textroom.rooms[roomName].id + "</code> " +
                                    "from that sample in your current configuration file, then restart Janus and try again."
                                );
                            } else {
                                that.onError(response["error"]);
                            }
                            return;
                        }
                        // We're in
                        // Any participants already in?
                        //console.log("Participants:", response.participants);
                        that.textroom.rooms[roomName].joined = true;
                        if (response.participants && response.participants.length > 0) {
                            for (var i in response.participants) {
                                var p = response.participants[i];
                                that.textroom.participants[p.username] = that.escapeXmlTags(p.display ? p.display : p.username);
                                if (p.username !== that.textroom.myid && that.textroom.participantsList.filter(username => username == p.username).length === 0) {
                                    // Add to the participants list
                                    that.trJoinRoom(that.trGetRoomName(p.username));
                                    that.textroom.participantsList.push(p.username);
                                }
                            }
                        }
                    };
                    //that.trLoadMessages(roomName);
                    let userTimerId = setInterval(() => {
                        if (that.$root.user != undefined) {

                            that.textroom.myid = that.$root.user.name; //заменить на id
                            that.textroom.username = that.$root.user.name; //заменить на id
                            
                            register.username = that.textroom.myid;
                            register.display = that.$root.user.name;
                            that.textroom.handle.data({
                                text: JSON.stringify(register),
                                error: function(reason) {
                                    that.onError(reason);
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
            //that.trJoinRoom(that.textroom.roomName);
            for (let i = 0; i < that.textroom.publicRooms.length; i++) {
                that.trJoinRoom(that.textroom.publicRooms[i]);
            }
        },
        trLoadMessages(roomName = '', url = '/chat/list?page=1') {
            let that = this;
            that.axios.get(url + '&sortBy[]=created_at&sortDesc[]=true&room=' + that.textroom.rooms[roomName].id + '&code=' + roomName)
                .then(response => {
                    for (var i = 0; i < response.data.data.length; i++) {
                        let chatMessage = response.data.data[i];
                        that.textroom.rooms[roomName].messages.unshift({
                            color: chatMessage.color,
                            datetime: that.getDateString(chatMessage.created_at),
                            message: chatMessage.message,
                            from: chatMessage.name,
                        });
                    }
                    if (response.data.next_page_url != null) {
                        that.trLoadMessages(roomName, response.data.next_page_url);
                    }
                }).finally(() => {
                    that.trScrollChat(roomName);
                });
        },
        trSendPrivateMsg (roomName = '') {
            let that = this;
            var data = that.textroom.participantsDatasend[username];
            if (data === "") {
                that.onError('Insert a message to send on the DataChannel');
                return;
            }
            var message = {
                textroom: "message",
                transaction: Janus.randomString(12),
                room: that.textroom.rooms[that.textroom.roomName].id,
                //to: username,
                text: data
            };
            that.textroom.handle.data({
                text: JSON.stringify(message),
                error: function(reason) { that.onError(reason); },
                success: function() {
                    that.textroom.rooms[roomName].messages.push({
                        color: 'purple',
                        datetime: that.getDateString(),
                        message: that.escapeXmlTags(data),
                        from: '[whisper from ' + that.textroom.username + ']',
                    });
                    that.trScrollChat(roomName);
                    that.textroom.participantsDatasend[username] = '';
                }
            });
        },

        trSendMsg(roomName = '') {
            let that = this;
            //var data = $('#datasend').val();
            var data = that.textroom.participantsDatasend[roomName];
            if(data === "") {
                that.onError('Insert a message to send on the DataChannel');
                return;
            }
            var message = {
                textroom: "message",
                transaction: Janus.randomString(12),
                room: that.textroom.rooms[roomName].id,
                text: data,
            };
            // Note: messages are always acknowledged by default. This means that you'll
            // always receive a confirmation back that the message has been received by the
            // server and forwarded to the recipients. If you do not want this to happen,
            // just add an ack:false property to the message above, and server won't send
            // you a response (meaning you just have to hope it succeeded).
            that.textroom.handle.data({
                text: JSON.stringify(message),
                error: function(reason) { that.onError(reason); },
                success: function() { that.textroom.participantsDatasend[roomName] = ''; }
            });
        },
        trSysMsg(message = '') {
            let that = this;
            var data = message;
            var message = {
                textroom: "message",
                transaction: Janus.randomString(12),
                room: that.textroom.rooms[that.textroom.roomName].id,
                text: data,
            };
            // Note: messages are always acknowledged by default. This means that you'll
            // always receive a confirmation back that the message has been received by the
            // server and forwarded to the recipients. If you do not want this to happen,
            // just add an ack:false property to the message above, and server won't send
            // you a response (meaning you just have to hope it succeeded).
            that.textroom.handle.data({
                text: JSON.stringify(message),
                error: function(reason) { that.onError(reason); },
                success: function() { /**/ }
            });
        },
        trScrollChat(roomName = '') {
            setTimeout(() => {
                if (document.getElementById('chatroom_' + roomName)) {
                    document.getElementById('chatroom_' + roomName).scrollTop = document.getElementById('chatroom_' + roomName)?.scrollHeight;
                }
            }, 500);
        },
        trGetRoomName(username = '') {
            return 'private_' + [username, this.textroom.username].sort().join('_');
        }
    },
}