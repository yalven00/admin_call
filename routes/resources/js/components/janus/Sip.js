import { Janus } from 'janus-gateway';
import { mapGetters } from 'vuex'
export default {
    data: () => ({
        //callPhone: '',
        //failedValidation: null,
        handle: null,
        localTracks: {},
        localVideos: 0,
        remoteTracks: {},
        remoteVideos: 0,
        registered: false,
        masterId: null,
        incoming: null,
        //incomingCalls: {},
        //incomingCallsList: [],
        online: false,
        //incomingUsers: {},
        //handset: '',
    }),
    mounted() {
        this.setTitle()
    },
    computed: {
        ...mapGetters('janus', {
            connect: 'connect',
        }),
        ...mapGetters('sip', {
            callPhone: 'callPhone',
            incomingCallsList: 'incomingCallsList',
            incomingUsers: 'incomingUsers',
            incomingCalls: 'incomingCalls',
            //handset: 'handset',

            triggerCheckPhone: 'checkPhone',
            triggerDoCall: 'sipDoCall',
            triggerAnswer: 'sipAnswer',
        }),
        failedValidation: {
            get () {
                return this.$store.state.sip.failedValidation
            },
            set (value) {
                this.$store.commit('sip/failedValidation', value)
            }
        },
        handset: {
            get () {
                return this.$store.state.sip.handset
            },
            set (value) {
                this.$store.commit('sip/handset', value)
            }
        },
        incomingCallsList: {
            get () {
                return this.$store.state.sip.incomingCallsList
            },
            set (value) {
                this.$store.commit('sip/incomingCallsList', value)
            }
        },
    },
    watch: {
        incomingUsers() {
            this.setTitle()
        },
        incomingCallsList() {
            this.setTitle()
        },
        callPhone() {
            this.setTitle()
        },
        handset() {
            this.setTitle()
        },

        triggerCheckPhone() {
            this.checkPhone()
        },
        triggerDoCall() {
            this.sipDoCall()
        },
        triggerAnswer(incomingCall) {
            this.sipAnswer(incomingCall)
        },
    },
    methods: {
        sipAttachPlugin() {
            let that = this;
            this.connect.attach({
                plugin: "janus.plugin.sip",
                opaqueId: "sip-"+Janus.randomString(12),
                success: function(pluginHandle) {
                    that.handle = pluginHandle;
                    Janus.log("Plugin attached! (" + that.handle.getPlugin() + ", id=" + that.handle.getId() + ")");
                    that.sipRegister();
                },
                error: function(error) {
                    Janus.error("  -- Error attaching plugin...", error);
                    that.setError("  -- Error attaching plugin... " + error)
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
                },
                slowLink: function(uplink, lost, mid) {
                    Janus.warn("Janus reports problems " + (uplink ? "sending" : "receiving") +
                        " packets on mid " + mid + " (" + lost + " lost packets)");
                },
                onmessage: function(msg, jsep) {
                    Janus.debug(" ::: Got a message :::", msg);
                    Janus.debug(" ::: Got a jsep :::", jsep);
                    // Any error?
                    var error = msg["error"];
                    if (error) {
                        if (!that.registered) {
                            //
                        } else {
                            // Reset status
                            that.handle.hangup();
                        }
                        that.setError(error);
                        return;
                    }
                    var callId = msg["call_id"];
                    var result = msg["result"];
                    if (result && result["event"]) {
                        var event = result["event"];
                        if (event === 'registration_failed') {
                            Janus.warn("Registration failed: " + result["code"] + " " + result["reason"]);
                            that.setError(result["code"] + " " + result["reason"]);
                            return;
                        }
                        if (event === 'registered') {
                            Janus.log("Successfully registered as " + result["username"] + "!");
                            that.setStatusName("Registered as '" + result["username"] + "'");
                            // TODO Enable buttons to call now
                            if (!that.registered) {
                                that.registered = true;
                                that.masterId = result["master_id"];
                            }
                        } else if (event === 'calling') {
                            Janus.log("Waiting for the peer to answer...");
                        } else if (event === 'incomingcall') {
                            Janus.log("Incoming call from " + result["username"] + "!");
                            that.handle.callId = callId;
                            var doAudio = true, doVideo = false;
                            var offerlessInvite = false;
                            if (jsep) {
                                // What has been negotiated?
                                doAudio = (jsep.sdp.indexOf("m=audio ") > -1);
                                doVideo = (jsep.sdp.indexOf("m=video ") > -1);
                                Janus.debug("Audio " + (doAudio ? "has" : "has NOT") + " been negotiated");
                                Janus.debug("Video " + (doVideo ? "has" : "has NOT") + " been negotiated");
                            } else {
                                Janus.log("This call doesn't contain an offer... we'll need to provide one ourselves");
                                offerlessInvite = true;
                                // In case you want to offer video when reacting to an offerless call, set this to true
                                doVideo = false;
                            }
                            // Is this the result of a transfer?
                            var transfer = "";
                            var referredBy = result["referred_by"];
                            if (referredBy) {
                                transfer = " (referred by " + referredBy + ")";
                                transfer = transfer.replace(new RegExp('<', 'g'), '&lt');
                                transfer = transfer.replace(new RegExp('>', 'g'), '&gt');
                            }
                            // Any security offered? A missing "srtp" attribute means plain RTP
                            var rtpType = "";
                            var srtp = result["srtp"];
                            if (srtp === "sdes_optional")
                                rtpType = " (SDES-SRTP offered)";
                            else if (srtp === "sdes_mandatory")
                                rtpType = " (SDES-SRTP mandatory)";
                            // Notify user
                            var extra = "";
                            if (offerlessInvite)
                                extra = " (no SDP offer provided)"
                            that.setStatusName("Incoming call from " + result["username"] + "!" + transfer + rtpType + extra);
                            let number = '';
                            try {
                                number = /sip:(.*)@.*/g.exec(result["username"])[1];
                            } catch (e) {}
                            that.incomingCalls[number] = {number, result, jsep, offerlessInvite, media: { audio: doAudio, video: doVideo }, callId};
                            if (that.incomingCallsList.filter(incomingCall => incomingCall == number).length == 0) {
                                that.incomingCallsList.push(number);
                                that.sipGetUserByPhone();
                            }
                            that.handset = 'green';
                            /*incoming = bootbox.dialog({
                                message: "Incoming call from " + result["username"] + "!" + transfer + rtpType + extra,
                                title: "Incoming call",
                                closeButton: false,
                                buttons: {
                                    success: {
                                        label: "Answer",
                                        className: "btn-success",
                                        callback: function() {
                                            incoming = null;
                                            $('#peer').val(result["username"]).attr('disabled', true);
                                            // Notice that we can only answer if we got an offer: if this was
                                            // an offerless call, we'll need to create an offer ourselves
                                            var sipcallAction = (offerlessInvite ? that.handle.createOffer : that.handle.createAnswer);
                                            sipcallAction(
                                                {
                                                    jsep: jsep,
                                                    media: { audio: doAudio, video: doVideo },
                                                    success: function(jsep) {
                                                        Janus.debug("Got SDP " + jsep.type + "! audio=" + doAudio + ", video=" + doVideo + ":", jsep);
                                                        var body = { request: "accept" };
                                                        // Note: as with "call", you can add a "srtp" attribute to
                                                        // negotiate/mandate SDES support for this incoming call.
                                                        // The default behaviour is to automatically use it if
                                                        // the caller negotiated it, but you may choose to require
                                                        // SDES support by setting "srtp" to "sdes_mandatory", e.g.:
                                                        //		var body = { request: "accept", srtp: "sdes_mandatory" };
                                                        // This way you'll tell the plugin to accept the call, but ONLY
                                                        // if SDES is available, and you don't want plain RTP. If it
                                                        // is not available, you'll get an error (452) back. You can
                                                        // also specify the SRTP profile to negotiate by setting the
                                                        // "srtp_profile" property accordingly (the default if not
                                                        // set in the request is "AES_CM_128_HMAC_SHA1_80")
                                                        // Note 2: by default, the SIP plugin auto-answers incoming
                                                        // re-INVITEs, without involving the browser/client: this is
                                                        // for backwards compatibility with older Janus clients that
                                                        // may not be able to handle them. If you want to receive
                                                        // re-INVITES to handle them yourself, specify it here, e.g.:
                                                        //		body["autoaccept_reinvites"] = false;
                                                        that.handle.send({ message: body, jsep: jsep });
                                                        $('#call').removeAttr('disabled').html('Hangup')
                                                            .removeClass("btn-success").addClass("btn-danger")
                                                            .unbind('click').click(doHangup);
                                                    },
                                                    error: function(error) {
                                                        Janus.error("WebRTC error:", error);
                                                        that.setError("WebRTC error... " + error.message);
                                                        // Don't keep the caller waiting any longer, but use a 480 instead of the default 486 to clarify the cause
                                                        var body = { request: "decline", code: 480 };
                                                        that.handle.send({ message: body });
                                                    }
                                                }
                                            );
                                        }
                                    },
                                    danger: {
                                        label: "Decline",
                                        className: "btn-danger",
                                        callback: function() {
                                            incoming = null;
                                            var body = { request: "decline" };
                                            that.handle.send({ message: body });
                                        }
                                    }
                                }
                            });*/
                        } else if (event === 'accepting') {
                            // Response to an offerless INVITE, let's wait for an 'accepted'
                        } else if (event === 'progress') {
                            Janus.log("There's early media from " + result["username"] + ", wairing for the call!", jsep);
                            // Call can start already: handle the remote answer
                            if (jsep) {
                                that.handle.handleRemoteJsep({ jsep: jsep, error: that.sipDoHangup });
                            }
                            that.setStatusName("Early media...");
                        } else if (event === 'accepted') {
                            console.log(result);
                            Janus.log(result["username"] + " accepted the call!", jsep);
                            // Call can start, now: handle the remote answer
                            if (jsep) {
                                that.handle.handleRemoteJsep({ jsep: jsep, error: that.sipDoHangup });
                            }
                            that.setStatusName("Call accepted!");
                            that.handle.callId = callId;
                        } else if (event === 'updatingcall') {
                            // We got a re-INVITE: while we may prompt the user (e.g.,
                            // to notify about media changes), to keep things simple
                            // we just accept the update and send an answer right away
                            Janus.log("Got re-INVITE");
                            var doAudio = (jsep.sdp.indexOf("m=audio ") > -1),
                                doVideo = (jsep.sdp.indexOf("m=video ") > -1);
                            that.handle.createAnswer(
                                {
                                    jsep: jsep,
                                    media: { audio: doAudio, video: doVideo },
                                    success: function(jsep) {
                                        Janus.debug("Got SDP " + jsep.type + "! audio=" + doAudio + ", video=" + doVideo + ":", jsep);
                                        var body = { request: "update" };
                                        that.handle.send({ message: body, jsep: jsep });
                                    },
                                    error: function(error) {
                                        Janus.error("WebRTC error:", error);
                                        that.setError("WebRTC error... " + error.message);
                                    }
                                });
                        } else if (event === 'message') {
                            // We got a MESSAGE
                            var sender = result["displayname"] ? result["displayname"] : result["sender"];
                            var content = result["content"];
                            content = content.replace(new RegExp('<', 'g'), '&lt');
                            content = content.replace(new RegExp('>', 'g'), '&gt');
                            that.setStatusName("Message from " + sender);
                        } else if (event === 'info') {
                            // We got an INFO
                            var sender = result["displayname"] ? result["displayname"] : result["sender"];
                            var content = result["content"];
                            content = content.replace(new RegExp('<', 'g'), '&lt');
                            content = content.replace(new RegExp('>', 'g'), '&gt');
                            that.setStatusName("Info from " + sender);
                        } else if (event === 'notify') {
                            // We got a NOTIFY
                            var notify = result["notify"];
                            var content = result["content"];
                            that.setStatusName("Notify (" + notify + ")");
                        } else /*if (event === 'transfer') {
                            // We're being asked to transfer the call, ask the user what to do
                            var referTo = result["refer_to"];
                            var referredBy = result["referred_by"] ? result["referred_by"] : "an unknown party";
                            var referId = result["refer_id"];
                            var replaces = result["replaces"];
                            var extra = ("referred by " + referredBy);
                            if (replaces)
                                extra += (", replaces call-ID " + replaces);
                            extra = extra.replace(new RegExp('<', 'g'), '&lt');
                            extra = extra.replace(new RegExp('>', 'g'), '&gt');
                            bootbox.confirm("Transfer the call to " + referTo + "? (" + extra + ")",
                                function(result) {
                                    if (result) {
                                        // Call the person we're being transferred to
                                        if (!that.handle.webrtcStuff.pc) {
                                            // Do it here
                                            $('#peer').val(referTo).attr('disabled', true);
                                            actuallyDoCall(sipcall, referTo, false, referId);
                                        } else {
                                            // We're in a call already, use a helper
                                            var h = -1;
                                            if (Object.keys(helpers).length > 0) {
                                                // See if any of the helpers if available
                                                for(var i in helpers) {
                                                    if (!helpers[i].that.handle.webrtcStuff.pc) {
                                                        h = parseInt(i);
                                                        break;
                                                    }
                                                }
                                            }
                                            if (h !== -1) {
                                                // Do in this helper
                                                $('#peer' + h).val(referTo).attr('disabled', true);
                                                actuallyDoCall(helpers[h].sipcall, referTo, false, referId);
                                            } else {
                                                // Create a new helper
                                                addHelper(function(id) {
                                                    // Do it here
                                                    $('#peer' + id).val(referTo).attr('disabled', true);
                                                    actuallyDoCall(helpers[id].sipcall, referTo, false, referId);
                                                });
                                            }
                                        }
                                    } else {
                                        // We're rejecting the transfer
                                        var body = { request: "decline", refer_id: referId };
                                        that.handle.send({ message: body });
                                    }
                                });
                        } else*/ if (event === 'hangup') {
                            Janus.log("Call hung up (" + result["code"] + " " + result["reason"] + ")!", result);
                            that.setError(result["code"] + " " + result["reason"]);
                            that.handset = 'green';
                            // Reset status
                            that.handle.hangup();
                            let number = '';
                            try {
                                number = /sip:(.*)@.*/g.exec(result["username"])[1];
                            } catch (e) {
                                let incomingCalls = Object.values(that.incomingCalls).filter(incomingCall => incomingCall.callId == callId);
                                if (incomingCalls.length) {
                                    number = incomingCalls[0].number;
                                }
                            }
                            delete that.incomingCalls[number];
                            that.incomingCallsList = that.incomingCallsList.filter(incomingCall => incomingCall != number);
                            if (that.incomingCallsList.length == 0) {
                                that.handset = '';
                            }
                        } else if (event === 'messagedelivery') {
                            // message delivery status
                            let reason = result["reason"];
                            let code = result["code"];
                            let callid = msg['call_id'];
                            if (code == 200) {
                                that.setStatusName(`${callid} Delivery Status: ${code} ${reason}`);
                            } else {
                                that.setError(`${callid} Delivery Status: ${code} ${reason}`);
                            }
                        }
                    }
                },
                onlocaltrack: function(track, on) {
                    Janus.debug("Local track " + (on ? "added" : "removed") + ":", track);
                    // We use the track ID as name of the element, but it may contain invalid characters
                    var trackId = track.id.replace(/[{}]/g, "");
                    if (!on) {
                        // Track removed, get rid of the stream and the rendering
                        var stream = that.localTracks[trackId];
                        if (stream) {
                            try {
                                var tracks = stream.getTracks();
                                for(var i in tracks) {
                                    var mst = tracks[i];
                                    if (mst)
                                        mst.stop();
                                }
                            } catch(e) {}
                        }
                        delete that.localTracks[trackId];
                        return;
                    }
                    // If we're here, a new track was added
                    var stream = that.localTracks[trackId];
                    if (stream) {
                        // We've been here already
                        return;
                    }
                    if (that.handle.webrtcStuff.pc.iceConnectionState !== "completed" &&
                            that.handle.webrtcStuff.pc.iceConnectionState !== "connected") {
                        /*$("#videoleft").parent().block({
                            message: '<b>Calling...</b>',
                            css: {
                                border: 'none',
                                backgroundColor: 'transparent',
                                color: 'white'
                            }
                        });*/
                    }
                },
                onremotetrack: function(track, mid, on) {
                    Janus.debug("Remote track (mid=" + mid + ") " + (on ? "added" : "removed") + ":", track);
                    if (!on) {
                        // Track removed, get rid of the stream and the rendering
                        var stream = that.remoteTracks[mid];
                        if (stream) {
                            try {
                                var tracks = stream.getTracks();
                                for(var i in tracks) {
                                    var mst = tracks[i];
                                    if (mst)
                                        mst.stop();
                                }
                            } catch(e) {}
                        }
                        delete that.remoteTracks[mid];
                        return;
                    }

                    if (track.kind === "audio") {
                        // New audio track: create a stream out of it, and use a hidden <audio> element
                        stream = new MediaStream();
                        stream.addTrack(track.clone());
                        that.remoteTracks[mid] = stream;
                        Janus.log("Created remote audio stream:", stream);
                        /*console.log('MID', mid);
                        console.log('MID', 'peervideom' + stream.id);
                        console.log('MID', that.remoteTracks);*/
                        let remoteAudio = new window.Audio();
                        remoteAudio.autoplay = true;
                        Janus.attachMediaStream(remoteAudio, stream);
                        //Janus.attachMediaStream(document.getElementById('peervideom' + stream.id), stream);
                        //$('#videoright').append('<audio class="hide" id="peervideom' + mid + '" autoplay playsinline/>');
                        //Janus.attachMediaStream($('#peervideom' + mid).get(0), stream);
                    }
                },
                oncleanup: function() {
                    Janus.log(" ::: Got a cleanup notification :::");
                    if (that.handle)
                        that.handle.callId = null;
                    that.localTracks = {};
                    that.localVideos = 0;
                    that.remoteTracks = {};
                    that.remoteVideos = 0;
                },
            });
        },
        sipRegister() {
            let userTimerId = setInterval(() => {
                if (this.$root.user != undefined) {
                    
                    var register = {
                        authuser: "janus",
                        display_name: this.$root.user.name,
                        proxy: "sip:112-24.ru:5060",
                        request: "register",
                        secret: "s8nbrg43",
                        username: "sip:" + this.$root.user.number + "@112-24.ru:5060",
                    };
                    this.handle.send({ message: register });

                    clearInterval(userTimerId);
                }
            }, 500);
        },
        sipHangup(call = {}) {
            delete this.incomingCalls[call.number];
            this.incomingCallsList = this.incomingCallsList.filter(incomingCall => incomingCall.number != call.number);
            if (this.incomingCallsList.length == 0) {
                this.handset = '';
            }
        },
        sipAnswer(call = {}) {
            let that = this;
            var sipcallAction = (call.offerlessInvite ? that.handle.createOffer : that.handle.createAnswer);
            sipcallAction(
                {
                    jsep: call.jsep,
                    media: call.media,
                    success: function(jsep) {
                        Janus.debug("Got SDP " + jsep.type + "! audio=" + call.media.audio + ", video=" + call.media.video + ":", jsep);
                        var body = { request: "accept" };
                        // Note: as with "call", you can add a "srtp" attribute to
                        // negotiate/mandate SDES support for this incoming call.
                        // The default behaviour is to automatically use it if
                        // the caller negotiated it, but you may choose to require
                        // SDES support by setting "srtp" to "sdes_mandatory", e.g.:
                        //		var body = { request: "accept", srtp: "sdes_mandatory" };
                        // This way you'll tell the plugin to accept the call, but ONLY
                        // if SDES is available, and you don't want plain RTP. If it
                        // is not available, you'll get an error (452) back. You can
                        // also specify the SRTP profile to negotiate by setting the
                        // "srtp_profile" property accordingly (the default if not
                        // set in the request is "AES_CM_128_HMAC_SHA1_80")
                        // Note 2: by default, the SIP plugin auto-answers incoming
                        // re-INVITEs, without involving the browser/client: this is
                        // for backwards compatibility with older Janus clients that
                        // may not be able to handle them. If you want to receive
                        // re-INVITES to handle them yourself, specify it here, e.g.:
                        //		body["autoaccept_reinvites"] = false;
                        that.handle.send({ message: body, jsep: jsep });
                        that.handset = 'red';
                    },
                    error: function(error) {
                        Janus.error("WebRTC error:", error);
                        that.setError("WebRTC error... " + error.message);
                        // Don't keep the caller waiting any longer, but use a 480 instead of the default 486 to clarify the cause
                        var body = { request: "decline", code: 480 };
                        that.handle.send({ message: body });
                        that.handset = 'green';
                    }
                }
            );
        },
        sipDoCall() {
            if (this.handset == 'red') {
                this.handset = 'green';
                this.sipDoHangup();
                return;
            } else {
                this.handset = 'red';
            }
            let that = this;
            // Call someone (from the main session or one of the helpers)
            var username = 'sip:' + that.callPhone + '@112-24.ru';;
            if(username === "") {
                that.setError('Please insert a valid SIP address (e.g., sip:pluto@example.com)');
                return;
            }
            if(username.indexOf("sip:") != 0 || username.indexOf("@") < 0) {
               that.setError('Please insert a valid SIP address (e.g., sip:pluto@example.com)');
                return;
            }
            // Call this URI
            Janus.log("This is a SIP audio call");
            that.sipActuallyDoCall(that.handle, username, false);
        },
        sipActuallyDoCall(handle, uri, doVideo, referId) {
            let that = this;
            handle.createOffer(
                {
                    media: {
                        audioSend: true, audioRecv: true,		// We DO want audio
                        videoSend: doVideo, videoRecv: doVideo	// We MAY want video
                    },
                    success: function(jsep) {
                        Janus.debug("Got SDP!", jsep);
                        // By default, you only pass the SIP URI to call as an
                        // argument to a "call" request. Should you want the
                        // SIP stack to add some custom headers to the INVITE,
                        // you can do so by adding an additional "headers" object,
                        // containing each of the headers as key-value, e.g.:
                        //		var body = { request: "call", uri: $('#peer').val(),
                        //			headers: {
                        //				"My-Header": "value",
                        //				"AnotherHeader": "another string"
                        //			}
                        //		};
                        var body = { request: "call", uri: uri };
                        // Note: you can also ask the plugin to negotiate SDES-SRTP, instead of the
                        // default plain RTP, by adding a "srtp" attribute to the request. Valid
                        // values are "sdes_optional" and "sdes_mandatory", e.g.:
                        //		var body = { request: "call", uri: $('#peer').val(), srtp: "sdes_optional" };
                        // "sdes_optional" will negotiate RTP/AVP and add a crypto line,
                        // "sdes_mandatory" will set the protocol to RTP/SAVP instead.
                        // Just beware that some endpoints will NOT accept an INVITE
                        // with a crypto line in it if the protocol is not RTP/SAVP,
                        // so if you want SDES use "sdes_optional" with care.
                        // Note 2: by default, the SIP plugin auto-answers incoming
                        // re-INVITEs, without involving the browser/client: this is
                        // for backwards compatibility with older Janus clients that
                        // may not be able to handle them. If you want to receive
                        // re-INVITES to handle them yourself, specify it here, e.g.:
                        //		body["autoaccept_reinvites"] = false;
                        if(referId) {
                            // In case we're originating this call because of a call
                            // transfer, we need to provide the internal reference ID
                            body["refer_id"] = referId;
                        }
                        handle.send({ message: body, jsep: jsep });
                    },
                    error: function(error) {
                        Janus.error(prefix + "WebRTC error...", error);
                        that.setError("WebRTC error... " + error.message);
                    }
                });
        },
        sipDoHangup() {
            // Hangup a call (on the main session or one of the helpers)
            var hangup = { request: "hangup" };
            this.handle.send({ message: hangup });
            this.handle.hangup();
        },
        checkPhone() {
            this.failedValidation = !/^[\d]{11}$/.test(this.callPhone) ? true : false;
            this.handset = this.failedValidation ? '' : 'green';
        },
        sipGetUserByPhone() {
            let that = this;
            //that.$set(that.incomingUsers, phoneUser.number, {});
            that.axios.get('/user/find?number=' + that.incomingCallsList[0])
            .then(response => {
                if (response.data.data.length) {
                    let phoneUser = response.data.data[0];
                    that.$set(that.incomingUsers, that.incomingCallsList[0], phoneUser);
                }
            });
        },
        setTitle() {
            if (this.incomingCallsList[0]) {
                this.$store.commit('title', 'Звонит: ' + (this.incomingUsers[this.incomingCallsList[0]]?.name ? this.incomingUsers[this.incomingCallsList[0]].name : this.incomingCallsList[0]));
            } else if (this.callPhone && this.handset == 'red') {
                this.$store.commit('title', 'Исходящий: ' + this.callPhone);
            } else {
                this.$store.commit('title', 'Линия свободна');
            }
        },
    },
}