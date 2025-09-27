import { Janus } from 'janus-gateway';
import _ from 'lodash';
import { mapGetters } from 'vuex'
export default {
    data: () => ({
        handle: null,
        room: 1234,
        username: "operator-"+Janus.randomString(12),
        opaqueId: "videoroom-"+Janus.randomString(12),  
        mystream: null,
        feedStreams: {},
        localTracks: {},
        //localTracksList: [],
        localVideos: 0,
        remoteTracks: {},
        //remoteTracksList: [],
        myid: null,
        mypvtid: null,
        subscriber_mode: false,
        doSimulcast: false,
        acodec: null,
        vcodec: null,
        bitrateTimer: [],
        simulcastStarted: {},
        feeds: {},
        feedStreams: {},
        remoteFeed: null,  
        subscriptions: {},
        creatingSubscription: false,
        slots: {},
        mids: {},
        subStreams: {},
        //onlyAudio: false,
        
        remoteVideos: 0,
        registered: false,
        masterId: null,
        incoming: null,
        incomingCalls: {},
    }),
    computed: {
        ...mapGetters('janus', {
            connect: 'connect',
        }),
        localTracksList: {
            get () {
                return this.$store.state.videoroom.localTracksList
            },
            set (value) {
                this.$store.commit('videoroom/localTracksList', value)
            }
        },
        remoteTracksList: {
            get () {
                return this.$store.state.videoroom.remoteTracksList
            },
            set (value) {
                this.$store.commit('videoroom/remoteTracksList', value)
            }
        },
        onlyAudio: {
            get () {
                return this.$store.state.videoroom.onlyAudio
            },
            set (value) {
                this.$store.commit('videoroom/onlyAudio', value)
            }
        },
    },
    methods: {
        vrAttachPlugin() {
            let that = this;
            this.connect.attach(
                {
                    plugin: "janus.plugin.videoroom",
                    opaqueId: that.opaqueId,
                    success: function(pluginHandle) {
                        that.handle = pluginHandle;
                        Janus.log("Plugin attached! (" + that.handle.getPlugin() + ", id=" + that.handle.getId() + ")");
                        Janus.log("  -- This is a publisher/manager");
                        // Prepare the username registration
                        //that.vrRegister();
                    },
                    error: function(error) {
                        Janus.error("  -- Error attaching plugin...", error);
                        that.setError("Error attaching plugin... " + error);
                    },
                    consentDialog: function(on) {
                        Janus.debug("Consent dialog should be " + (on ? "on" : "off") + " now");
                    },
                    iceState: function(state) {
                        Janus.log("ICE state changed to " + state);
                    },
                    mediaState: function(medium, on, mid) {
                        Janus.log("Janus " + (on ? "started" : "stopped") + " receiving our " + medium + " (mid=" + mid + ")");
                    },
                    webrtcState: function(on) {
                        Janus.log("Janus says our WebRTC PeerConnection is " + (on ? "up" : "down") + " now");
                        if (!on)
                            return;
                        // This controls allows us to override the global room bitrate cap
                        /*$('#bitrate a').click(function() {
                            var id = $(this).attr("id");
                            var bitrate = parseInt(id)*1000;
                            if (bitrate === 0) {
                                Janus.log("Not limiting bandwidth via REMB");
                            } else {
                                Janus.log("Capping bandwidth to " + bitrate + " via REMB");
                            }
                            $('#bitrateset').html($(this).html() + '<span class="caret"></span>').parent().removeClass('open');
                            that.handle.send({ message: { request: "configure", bitrate: bitrate }});
                            return false;
                        });*/
                    },
                    slowLink: function(uplink, lost, mid) {
                        Janus.warn("Janus reports problems " + (uplink ? "sending" : "receiving") +
                            " packets on mid " + mid + " (" + lost + " lost packets)");
                    },
                    onmessage: function(msg, jsep) {
                        Janus.debug(" ::: Got a message (publisher) :::", msg);
                        var event = msg["videoroom"];
                        Janus.debug("Event: " + event);
                        if (event != undefined && event != null) {
                            if (event === "joined") {
                                // Publisher/manager created, negotiate WebRTC and attach to existing feeds, if any
                                that.myid = msg["id"];
                                that.mypvtid = msg["private_id"];
                                Janus.log("Successfully joined room " + msg["room"] + " with ID " + that.myid);
                                if (!that.subscriber_mode) {
                                    that.vrPublishOwnFeed(true);
                                }
                                // Any new feed to attach to?
                                if (msg["publishers"]) {
                                    var list = msg["publishers"];
                                    Janus.debug("Got a list of available publishers/feeds:", list);
                                    var sources = null;
                                    for (var f in list) {
                                        var id = list[f]["id"];
                                        var display = list[f]["display"];
                                        var streams = list[f]["streams"];
                                        for (var i in streams) {
                                            var stream = streams[i];
                                            stream["id"] = id;
                                            stream["display"] = display;
                                        }
                                        that.feedStreams[id] = {
                                            id: id,
                                            display: display,
                                            streams: streams
                                        }
                                        Janus.debug("  >> [" + id + "] " + display + ":", streams);
                                        if (!sources)
                                            sources = [];
                                        sources.push(streams);
                                    }
                                    if (sources)
                                        that.vrSubscribeTo(sources);
                                }
                                bus.$emit('joinCall', {room: msg.room, first: !(msg["publishers"] && msg["publishers"].length), onlyAudio: that.onlyAudio});
                                /*if (msg["publishers"] && msg["publishers"].length) {
                                    //that.trSysMsg('Присоединился к ' + (that.onlyAudio ? 'аудио' : 'видео') + ' звоноку');
                                } else {
                                    //that.trSysMsg('Создал ' + (that.onlyAudio ? 'аудио' : 'видео') + ' звонок');
                                }*/
                            } else if (event === "destroyed") {
                                // The room has been destroyed
                                Janus.warn("The room has been destroyed!");
                                that.setError("The room has been destroyed", function() {
                                    window.location.reload();
                                });
                            } else if (event === "event") {
                                // Any info on our streams or a new feed to attach to?
                                if (msg["streams"]) {
                                    var streams = msg["streams"];
                                    for (var i in streams) {
                                        var stream = streams[i];
                                        stream["id"] = that.myid;
                                        stream["display"] = that.usernam;
                                    }
                                    that.feedStreams[that.myid] = {
                                        id: that.myid,
                                        display: that.usernam,
                                        streams: streams
                                    }
                                } else if (msg["publishers"]) {
                                    var list = msg["publishers"];
                                    Janus.debug("Got a list of available publishers/feeds:", list);
                                    var sources = null;
                                    for (var f in list) {
                                        var id = list[f]["id"];
                                        var display = list[f]["display"];
                                        var streams = list[f]["streams"];
                                        for (var i in streams) {
                                            var stream = streams[i];
                                            stream["id"] = id;
                                            stream["display"] = display;
                                        }
                                        that.feedStreams[id] = {
                                            id: id,
                                            display: display,
                                            streams: streams
                                        }
                                        Janus.debug("  >> [" + id + "] " + display + ":", streams);
                                        if (!sources)
                                            sources = [];
                                        sources.push(streams);
                                    }
                                    if (sources)
                                        that.vrSubscribeTo(sources);
                                } else if (msg["leaving"]) {
                                    // One of the publishers has gone away?
                                    var leaving = msg["leaving"];
                                    Janus.log("Publisher left: " + leaving);
                                    that.vrUnsubscribeFrom(leaving);
                                    bus.$emit('leaveCall', {room: msg.room, last: !(that.remoteTracksList && that.remoteTracksList.length), onlyAudio: that.onlyAudio});
                                    /*if (that.remoteTracksList && that.remoteTracksList.length) {
                                        //that.trSysMsg('Покинул ' + (that.onlyAudio ? 'аудио' : 'видео') + ' звонок');
                                    } else {
                                        //that.trSysMsg('Завершил ' + (that.onlyAudio ? 'аудио' : 'видео') + ' звонок. Время разговора: 1:30');
                                    }*/
                                    return;
                                } else if (msg["unpublished"]) {
                                    // One of the publishers has unpublished?
                                    var unpublished = msg["unpublished"];
                                    Janus.log("Publisher left: " + unpublished);
                                    if (unpublished === 'ok') {
                                        // That's us
                                        that.handle.hangup();
                                        return;
                                    }
                                    that.vrUnsubscribeFrom(unpublished);
                                } else if (msg["error"]) {
                                    if (msg["error_code"] === 426) {
                                        // This is a "no such room" error: give a more meaningful description
                                        that.setError(
                                            "<p>Apparently room <code>" + that.room + "</code> (the one this demo uses as a test room) " +
                                            "does not exist...</p><p>Do you have an updated <code>janus.plugin.cfg</code> " +
                                            "configuration file? If not, make sure you copy the details of room <code>" + that.room + "</code> " +
                                            "from that sample in your current configuration file, then restart Janus and try again."
                                        );
                                    } else {
                                        that.setError(msg["error"]);
                                    }
                                }
                            }
                        }
                        if (jsep) {
                            Janus.debug("Handling SDP as well...", jsep);
                            that.handle.handleRemoteJsep({ jsep: jsep });
                            // Check if any of the media we wanted to publish has
                            // been rejected (e.g., wrong or unsupported codec)
                            var audio = msg["audio_codec"];
                            if (that.mystream && that.mystream.getAudioTracks() && that.mystream.getAudioTracks().length > 0 && !audio) {
                                // Audio has been rejected
                                that.setError("Our audio stream has been rejected, viewers won't hear us");
                            }
                            var video = msg["video_codec"];
                            if (that.mystream && that.mystream.getVideoTracks() && that.mystream.getVideoTracks().length > 0 && !video) {
                                // Video has been rejected
                                that.setError("Our video stream has been rejected, viewers won't see us");
                                // Hide the webcam video
                                /*$('#myvideo').hide();
                                $('#videolocal').append(
                                    '<div class="no-video-container">' +
                                        '<i class="fa fa-video-camera fa-5 no-video-icon" style="height: 100%;"></i>' +
                                        '<span class="no-video-text" style="font-size: 16px;">Video rejected, no webcam</span>' +
                                    '</div>');*/
                            }
                        }
                    },
                    onlocaltrack: function(track, on) {
                        Janus.debug(" ::: Got a local track event :::");
                        Janus.debug("Local track " + (on ? "added" : "removed") + ":", track);
                        // We use the track ID as name of the element, but it may contain invalid characters
                        var trackId = track.id.replace(/[{}]/g, "");
                        if (!on) {
                            // Track removed, get rid of the stream and the rendering
                            var stream = that.localTracks[trackId];
                            if (stream) {
                                try {
                                    var tracks = stream.getTracks();
                                    for (var i in tracks) {
                                        var mst = tracks[i];
                                        if (mst)
                                            mst.stop();
                                    }
                                } catch(e) {}
                            }
                            if (track.kind === "video") {
                                //$('#myvideo' + trackId).remove();
                                that.localVideos--;
                                if (that.localVideos === 0) {
                                    // No video, at least for now: show a placeholder
                                    /*if ($('#videolocal .no-video-container').length === 0) {
                                        $('#videolocal').append(
                                            '<div class="no-video-container">' +
                                                '<i class="fa fa-video-camera fa-5 no-video-icon"></i>' +
                                                '<span class="no-video-text">No webcam available</span>' +
                                            '</div>');
                                    }*/
                                }
                            }
                            delete that.localTracks[trackId];
                            delete that.localTracksList.filter(track => track == trackId)
                            return;
                        }
                        // If we're here, a new track was added
                        var stream = that.localTracks[trackId];
                        if (stream) {
                            // We've been here already
                            return;
                        }
                        //$('#videos').removeClass('hide').show();
                        /*if ($('#mute').length === 0) {
                            // Add a 'mute' button
                            $('#videolocal').append('<button class="btn btn-warning btn-xs" id="mute" style="position: absolute; bottom: 0px; left: 0px; margin: 15px;">Mute</button>');
                            $('#mute').click(toggleMute);
                            // Add an 'unpublish' button
                            $('#videolocal').append('<button class="btn btn-warning btn-xs" id="unpublish" style="position: absolute; bottom: 0px; right: 0px; margin: 15px;">Unpublish</button>');
                            $('#unpublish').click(unpublishOwnFeed);
                        }*/
                        if (track.kind === "audio") {
                            // We ignore local audio tracks, they'd generate echo anyway
                            if (that.localVideos === 0) {
                                // No video, at least for now: show a placeholder
                                /*if ($('#videolocal .no-video-container').length === 0) {
                                    $('#videolocal').append(
                                        '<div class="no-video-container">' +
                                            '<i class="fa fa-video-camera fa-5 no-video-icon"></i>' +
                                            '<span class="no-video-text">No webcam available</span>' +
                                        '</div>');
                                }*/
                            }
                        } else {
                            // New video track: create a stream out of it
                            that.localVideos++;
                            //$('#videolocal .no-video-container').remove();
                            stream = new MediaStream();
                            stream.addTrack(track.clone());
                            that.localTracks[trackId] = stream;
                            if (that.localTracksList.filter(track => track == trackId).length == 0) {
                                that.localTracksList.push(trackId);
                            }
                            Janus.log("Created local stream:", stream);
                            Janus.log(stream.getTracks());
                            Janus.log(stream.getVideoTracks());
                            Janus.log("Created local stream localTracks:", that.localTracksList);
                            //$('#videolocal').append('<video class="rounded centered" id="myvideo' + trackId + '" width=100% autoplay playsinline muted="muted"/>');
                            setTimeout(() => { Janus.attachMediaStream(document.getElementById('myvideo' + trackId), stream); }, 1000);
                        }
                        if (that.handle.webrtcStuff.pc.iceConnectionState !== "completed" &&
                                that.handle.webrtcStuff.pc.iceConnectionState !== "connected") {
                            /*$("#videolocal").parent().parent().block({
                                message: '<b>Publishing...</b>',
                                css: {
                                    border: 'none',
                                    backgroundColor: 'transparent',
                                    color: 'white'
                                }
                            });*/
                        }
                    },
                    onremotetrack: function(track, mid, on) {
                        // The publisher stream is sendonly, we don't expect anything here
                    },
                    oncleanup: function() {
                        Janus.log(" ::: Got a cleanup notification: we are unpublished now :::");
                        that.mystream = null;
                        delete that.feedStreams[that.myid];
                        /*$('#videolocal').html('<button id="publish" class="btn btn-primary">Publish</button>');
                        $('#publish').click(function() { that.vrPublishOwnFeed(true); });
                        $("#videolocal").parent().parent().unblock();
                        $('#bitrate').parent().parent().addClass('hide');
                        $('#bitrate a').unbind('click');*/
                        that.localTracks = {};
                        that.localTracksList = [];
                        that.localVideos = 0;
                    },
                }
            );
        },
        arRegister() {
            this.onlyAudio = true;
            this.vrRegister();
        },
        createRoom(success = function() {}) {
            let that = this;
            
            that.axios.post('/chat/room?code=' + that.roomName)
                .then(response => {
                    let room = response.data;

                    that.room = room.id;

                    that.handle.send({
                        message: {
                            request: "create",
                            room: room.id,
                            description: room.code,
                            //secret: "adminpwd",
                            transaction: Janus.randomString(12),
                        },
                        error: function(reason) {
                            that.handle.send({
                                message: {
                                    request: "edit",
                                    room: room.id,
                                    new_description: room.code,
                                    //secret: "adminpwd",
                                    transaction: Janus.randomString(12),
                                },
                                error: function(reason) {
                                    console.error(reason);
                                    success();
                                },
                                success: function() {
                                    success();
                                },
                            });
                        },
                        success: function() {
                            success();
                        },
                    });
                });
        },
        vrRegister() {
            let that = this;
            that.createRoom(function() {
                var register = {
                    request: "join",
                    room: that.room,
                    ptype: "publisher",
                    display: that.username
                };
                //that.username = that.$helpers.escapeXmlTags(that.username);
                let userTimerId = setInterval(() => {
                    if (that.$root.user != undefined) {
    
                        register.username = that.myid = that.$root.user.id; //заменить на id
                        register.display = that.username = '' + that.$root.user.id; //заменить на id
    
                        that.handle.send({ message: register });
    
                        clearInterval(userTimerId);
                    }
                }, 500);
            });
        },
        vrPublishOwnFeed(useAudio) {
            let that = this;
            // Publish our stream
            that.handle.createOffer(
                {
                    // Add data:true here if you want to publish datachannels as well
                    media: { audioRecv: false, videoRecv: false, audioSend: useAudio, videoSend: !that.onlyAudio },	// Publishers are sendonly
                    // If you want to test simulcasting (Chrome and Firefox only), then
                    // pass a ?simulcast=true when opening this demo page: it will turn
                    // the following 'simulcast' property to pass to janus.js to true
                    simulcast: that.doSimulcast,
                    success: function(jsep) {
                        Janus.debug("Got publisher SDP!");
                        Janus.debug(jsep);
                        var publish = { request: "configure", audio: useAudio, video: !that.onlyAudio };
                        // You can force a specific codec to use when publishing by using the
                        // audiocodec and videocodec properties, for instance:
                        // 		publish["audiocodec"] = "opus"
                        // to force Opus as the audio codec to use, or:
                        // 		publish["videocodec"] = "vp9"
                        // to force VP9 as the videocodec to use. In both case, though, forcing
                        // a codec will only work if: (1) the codec is actually in the SDP (and
                        // so the browser supports it), and (2) the codec is in the list of
                        // allowed codecs in a room. With respect to the point (2) above,
                        // refer to the text in janus.plugin.cfg for more details
                        if (that.acodec)
                            publish["audiocodec"] = that.acodec;
                        if (that.vcodec)
                            publish["videocodec"] = that.vcodec;
                        that.handle.send({ message: publish, jsep: jsep });
                    },
                    error: function(error) {
                        Janus.error("WebRTC error:", error);
                        if (useAudio) {
                            that.vrPublishOwnFeed(false);
                        } else {
                            that.setError("WebRTC error... " + error.message);
                        }
                    }
                });
        },
        vrSubscribeTo(sources) {
            let that = this;
            // Check if we're still creating the subscription handle
            if (that.creatingSubscription) {
                // Still working on the handle, send this request later when it's ready
                setTimeout(function() {
                    that.vrSubscribeTo(sources);
                }, 500);
                return;
            }
            // If we already have a working subscription handle, just update that one
            if (that.remoteFeed) {
                // Prepare the streams to subscribe to, as an array: we have the list of
                // streams the feeds are publishing, so we can choose what to pick or skip
                var subscription = [];
                for (var s in sources) {
                    var streams = sources[s];
                    for (var i in streams) {
                        var stream = streams[i];
                        // If the publisher is VP8/VP9 and this is an older Safari, let's avoid video
                        if (stream.type === "video" && Janus.webRTCAdapter.browserDetails.browser === "safari" &&
                                (stream.codec === "vp9" || (stream.codec === "vp8" && !Janus.safariVp8))) {
                            that.onStatus("Publisher is using " + stream.codec.toUpperCase +
                                ", but Safari doesn't support it: disabling video stream #" + stream.mindex);
                            continue;
                        }
                        if (stream.disabled) {
                            Janus.log("Disabled stream:", stream);
                            // TODO Skipping for now, we should unsubscribe
                            continue;
                        }
                        if (that.subscriptions[stream.id] && that.subscriptions[stream.id][stream.mid]) {
                            Janus.log("Already subscribed to stream, skipping:", stream);
                            continue;
                        }
                        // Find an empty slot in the UI for each new source
                        if (!that.feedStreams[stream.id].slot) {
                            var slot;
                            for (var i=1;i<6;i++) {
                                if (!that.feeds[i]) {
                                    slot = i;
                                    that.feeds[slot] = stream.id;
                                    that.feedStreams[stream.id].slot = slot;
                                    that.feedStreams[stream.id].remoteVideos = 0;
                                    //$('#remote' + slot).removeClass('hide').html(escapeXmlTags(stream.display)).show();
                                    break;
                                }
                            }
                        }
                        subscription.push({
                            feed: stream.id,	// This is mandatory
                            mid: stream.mid		// This is optional (all streams, if missing)
                        });
                        if (!that.subscriptions[stream.id])
                            that.subscriptions[stream.id] = {};
                        that.subscriptions[stream.id][stream.mid] = true;
                    }
                }
                if (subscription.length === 0) {
                    // Nothing to do
                    return;
                }
                that.remoteFeed.send({ message: {
                    request: "subscribe",
                    streams: subscription
                }});
                // Nothing else we need to do
                return;
            }
            // If we got here, we're creating a new handle for the subscriptions (we only need one)
            that.creatingSubscription = true;
            that.connect.attach(
                {
                    plugin: "janus.plugin.videoroom",
                    opaqueId: that.opaqueId,
                    success: function(pluginHandle) {
                        that.remoteFeed = pluginHandle;
                        that.remoteTracks = {};
                        that.remoteTracksList = [];
                        Janus.log("Plugin attached! (" + that.remoteFeed.getPlugin() + ", id=" + that.remoteFeed.getId() + ")");
                        Janus.log("  -- This is a multistream subscriber");
                        // Prepare the streams to subscribe to, as an array: we have the list of
                        // streams the feed is publishing, so we can choose what to pick or skip
                        var subscription = [];
                        for (var s in sources) {
                            var streams = sources[s];
                            for (var i in streams) {
                                var stream = streams[i];
                                // If the publisher is VP8/VP9 and this is an older Safari, let's avoid video
                                if (stream.type === "video" && Janus.webRTCAdapter.browserDetails.browser === "safari" &&
                                        (stream.codec === "vp9" || (stream.codec === "vp8" && !Janus.safariVp8))) {
                                    that.onStatus("Publisher is using " + stream.codec.toUpperCase +
                                        ", but Safari doesn't support it: disabling video stream #" + stream.mindex);
                                    continue;
                                }
                                if (stream.disabled) {
                                    Janus.log("Disabled stream:", stream);
                                    // TODO Skipping for now, we should unsubscribe
                                    continue;
                                }
                                Janus.log("Subscribed to " + stream.id + "/" + stream.mid + "?", that.subscriptions);
                                if (that.subscriptions[stream.id] && that.subscriptions[stream.id][stream.mid]) {
                                    Janus.log("Already subscribed to stream, skipping:", stream);
                                    continue;
                                }
                                // Find an empty slot in the UI for each new source
                                if (!that.feedStreams[stream.id].slot) {
                                    var slot;
                                    for (var i=1;i<6;i++) {
                                        if (!that.feeds[i]) {
                                            slot = i;
                                            that.feeds[slot] = stream.id;
                                            that.feedStreams[stream.id].slot = slot;
                                            that.feedStreams[stream.id].remoteVideos = 0;
                                            //$('#remote' + slot).removeClass('hide').html(escapeXmlTags(stream.display)).show();
                                            break;
                                        }
                                    }
                                }
                                subscription.push({
                                    feed: stream.id,	// This is mandatory
                                    mid: stream.mid		// This is optional (all streams, if missing)
                                });
                                if (!that.subscriptions[stream.id])
                                    that.subscriptions[stream.id] = {};
                                that.subscriptions[stream.id][stream.mid] = true;
                            }
                        }
                        // We wait for the plugin to send us an offer
                        var subscribe = {
                            request: "join",
                            room: that.room,
                            ptype: "subscriber",
                            streams: subscription,
                            private_id: that.mypvtid
                        };
                        that.remoteFeed.send({ message: subscribe });
                    },
                    error: function(error) {
                        Janus.error("  -- Error attaching plugin...", error);
                        that.setError("Error attaching plugin... " + error);
                    },
                    iceState: function(state) {
                        Janus.log("ICE state (remote feed) changed to " + state);
                    },
                    webrtcState: function(on) {
                        Janus.log("Janus says this WebRTC PeerConnection (remote feed) is " + (on ? "up" : "down") + " now");
                    },
                    slowLink: function(uplink, lost, mid) {
                        Janus.warn("Janus reports problems " + (uplink ? "sending" : "receiving") +
                            " packets on mid " + mid + " (" + lost + " lost packets)");
                    },
                    onmessage: function(msg, jsep) {
                        Janus.debug(" ::: Got a message (subscriber) :::", msg);
                        var event = msg["videoroom"];
                        Janus.debug("Event: " + event);
                        if (msg["error"]) {
                            that.setError(msg["error"]);
                        } else if (event) {
                            if (event === "attached") {
                                // Now we have a working subscription, next requests will update this one
                                that.creatingSubscription = false;
                                Janus.log("Successfully attached to feed in room " + msg["room"]);
                            } else if (event === "event") {
                                // Check if we got an event on a simulcast-related event from this publisher
                                var mid = msg["mid"];
                                var substream = msg["substream"];
                                var temporal = msg["temporal"];
                                if ((substream !== null && substream !== undefined) || (temporal !== null && temporal !== undefined)) {
                                    // Check which this feed this refers to
                                    var sub = that.subStreams[mid];
                                    var feed = that.feedStreams[sub.feed_id];
                                    var slot = that.slots[mid];
                                    if (!simulcastStarted[slot]) {
                                        simulcastStarted[slot] = true;
                                        // Add some new buttons
                                        //addSimulcastButtons(slot, true);
                                    }
                                    // We just received notice that there's been a switch, update the buttons
                                    //updateSimulcastButtons(slot, substream, temporal);
                                }
                            } else {
                                // What has just happened?
                            }
                        }
                        if (msg["streams"]) {
                            // Update map of subscriptions by mid
                            for (var i in msg["streams"]) {
                                var mid = msg["streams"][i]["mid"];
                                that.subStreams[mid] = msg["streams"][i];
                                var feed = that.feedStreams[msg["streams"][i]["feed_id"]];
                                if (feed && feed.slot) {
                                    that.slots[mid] = feed.slot;
                                    that.mids[feed.slot] = mid;
                                }
                            }
                        }
                        if (jsep) {
                            Janus.debug("Handling SDP as well...", jsep);
                            // Answer and attach
                            that.remoteFeed.createAnswer(
                                {
                                    jsep: jsep,
                                    // Add data:true here if you want to subscribe to datachannels as well
                                    // (obviously only works if the publisher offered them in the first place)
                                    media: { audioSend: false, videoSend: false },	// We want recvonly audio/video
                                    success: function(jsep) {
                                        Janus.debug("Got SDP!");
                                        Janus.debug(jsep);
                                        var body = { request: "start", room: that.videoroom };
                                        that.remoteFeed.send({ message: body, jsep: jsep });
                                    },
                                    error: function(error) {
                                        Janus.error("WebRTC error:", error);
                                        that.setError("WebRTC error... " + error.message);
                                    }
                                });
                        }
                    },
                    onlocaltrack: function(track, on) {
                        // The subscriber stream is recvonly, we don't expect anything here
                    },
                    onremotetrack: function(track, mid, on) {
                        Janus.debug("Remote track (mid=" + mid + ") " + (on ? "added" : "removed") + ":", track);
                        // Which publisher are we getting on this mid?
                        var sub = that.subStreams[mid];
                        var feed = that.feedStreams[sub.feed_id];
                        Janus.debug(" >> This track is coming from feed " + sub.feed_id + ":", feed);
                        var slot = that.slots[mid];
                        if (feed && !slot) {
                            slot = feed.slot;
                            that.slots[mid] = feed.slot;
                            that.mids[feed.slot] = mid;
                        }
                        Janus.debug(" >> mid " + mid + " is in slot " + slot);
                        var stream = that.remoteTracks[slot];
                        if (!on) {
                            // Track removed, get rid of the stream and the rendering
                            if (stream) {
                                try {
                                    var tracks = stream.getTracks();
                                    for (var i in tracks) {
                                        var mst = tracks[i];
                                        if (mst)
                                            mst.stop();
                                    }
                                } catch(e) {}
                            }
                            //$('#remotevideo' + slot + '-' + mid).remove();
                            if (track.kind === "video" && feed) {
                                feed.remoteVideos--;
                                if (feed.remoteVideos === 0) {
                                    // No video, at least for now: show a placeholder
                                    /*if ($('#videoremote' + slot + ' .no-video-container').length === 0) {
                                        $('#videoremote' + slot).append(
                                            '<div class="no-video-container">' +
                                                '<i class="fa fa-video-camera fa-5 no-video-icon"></i>' +
                                                '<span class="no-video-text">No remote video available</span>' +
                                            '</div>');
                                    }*/
                                }
                            }
                            delete that.remoteTracks[slot];
                            that.remoteTracksList = that.remoteTracksList.filter(track => track != slot);
                            delete that.slots[mid];
                            delete that.mids[slot];
                            return;
                        }
                        // If we're here, a new track was added
                        if (feed.spinner) {
                            feed.spinner.stop();
                            feed.spinner = null;
                        }
                        /*if ($('#remotevideo' + slot + '-' + mid).length > 0)
                            return;*/
                        if (stream) {

                        } else {
                            stream = new MediaStream();
                        }
                        stream.getTracks().filter(t => t.kind == track.kind).forEach(t => stream.removeTrack(t));
                        stream.addTrack(track.clone());
                        that.remoteTracks[slot] = stream;
                        if (that.remoteTracksList.filter(track => track == slot).length == 0) {
                            that.remoteTracksList.push(slot);
                        }
                        Janus.log("Created remote video stream:", stream);
                        setTimeout(() => { Janus.attachMediaStream(document.getElementById('remotevideo' + slot), stream); }, 1000);
                        /*if (track.kind === "audio") {
                            // New audio track: create a stream out of it, and use a hidden <audio> element
                            stream = new MediaStream();
                            stream.addTrack(track.clone());
                            that.remoteTracks[mid] = stream;
                            Janus.log("Created remote audio stream:", stream);
                            //$('#videoremote' + slot).append('<audio class="hide" id="remotevideo' + slot + '-' + mid + '" autoplay playsinline/>');
                            Janus.attachMediaStream($('#remotevideo' + slot + '-' + mid).get(0), stream);
                            if (feed.remoteVideos === 0) {
                                // No video, at least for now: show a placeholder
                                if ($('#videoremote' + slot + ' .no-video-container').length === 0) {
                                    $('#videoremote' + slot).append(
                                        '<div class="no-video-container">' +
                                            '<i class="fa fa-video-camera fa-5 no-video-icon"></i>' +
                                            '<span class="no-video-text">No remote video available</span>' +
                                        '</div>');
                                }
                            }
                        } else {
                            // New video track: create a stream out of it
                            feed.remoteVideos++;
                            //$('#videoremote' + slot + ' .no-video-container').remove();
                            stream = new MediaStream();
                            stream.addTrack(track.clone());
                            that.remoteTracks[mid] = stream;
                            Janus.log("Created remote video stream:", stream);
                            $('#videoremote' + slot).append('<video class="rounded centered" id="remotevideo' + slot + '-' + mid + '" width=100% autoplay playsinline/>');
                            $('#videoremote' + slot).append(
                                '<span class="label label-primary hide" id="curres'+slot+'" style="position: absolute; bottom: 0px; left: 0px; margin: 15px;"></span>' +
                                '<span class="label label-info hide" id="curbitrate'+slot+'" style="position: absolute; bottom: 0px; right: 0px; margin: 15px;"></span>');
                            Janus.attachMediaStream($('#remotevideo' + slot + '-' + mid).get(0), stream);
                            // Note: we'll need this for additional videos too
                            if (!bitrateTimer[slot]) {
                                $('#curbitrate' + slot).removeClass('hide').show();
                                bitrateTimer[slot] = setInterval(function() {
                                    if (!$("#videoremote" + slot + ' video').get(0))
                                        return;
                                    // Display updated bitrate, if supported
                                    var bitrate = that.remoteFeed.getBitrate(mid);
                                    $('#curbitrate' + slot).text(bitrate);
                                    // Check if the resolution changed too
                                    var width = $("#videoremote" + slot + ' video').get(0).videoWidth;
                                    var height = $("#videoremote" + slot + ' video').get(0).videoHeight;
                                    if (width > 0 && height > 0)
                                        $('#curres' + slot).removeClass('hide').text(width+'x'+height).show();
                                }, 1000);
                            }
                        }*/
                    },
                    oncleanup: function() {
                        Janus.log(" ::: Got a cleanup notification (remote feed) :::");
                        /*for (var i=1;i<6;i++) {
                            $('#remotevideo'+i).remove();
                            $('#waitingvideo'+i).remove();
                            $('#novideo'+i).remove();
                            $('#curbitrate'+i).remove();
                            $('#curres'+i).remove();
                            if (bitrateTimer[i])
                                clearInterval(bitrateTimer[i]);
                            bitrateTimer[i] = null;
                            that.feedStreams[i].simulcastStarted = false;
                            that.feedStreams[i].remoteVideos = 0;
                            $('#simulcast'+i).remove();
                        }*/
                        that.remoteTracks = {};
                    }
                });
        },
        vrUnsubscribeFrom(id) {
            let that = this;
            // Unsubscribe from this publisher
            var feed = that.feedStreams[id];
            if (!feed)
                return;
            Janus.debug("Feed " + id + " (" + feed.display + ") has left the room, detaching");
            if (that.bitrateTimer[feed.slot])
                clearInterval(that.bitrateTimer[feed.slot]);
                that.bitrateTimer[feed.slot] = null;
            delete that.simulcastStarted[feed.slot];
            //$('#simulcast' + feed.slot).remove();
            delete that.feeds[feed.slot];
            that.feeds.slot = 0;
            delete that.feedStreams[id];
            // Send an unsubscribe request
            var unsubscribe = {
                request: "unsubscribe",
                streams: [{ feed: id }]
            };
            if (that.remoteFeed != null)
                that.remoteFeed.send({ message: unsubscribe });
            delete that.subscriptions[id];
        },
        vrToggleMute(trackId = '') {
        },
        vrAudioMute(mute = true) {
            if (mute) {
                this.handle.muteAudio();
            } else {
                this.handle.unmuteAudio();
            }
        },
        vrVideoMute(mute = true) {
            if (mute) {
                this.handle.muteVideo();
            } else {
                this.handle.unmuteVideo();
            }
        },
        vrLeave(trackId = '') {
            this.handle.hangup();
	        this.handle.send({ message: { request: "leave" } });
            this.vrAttachPlugin();
        },
    },
}