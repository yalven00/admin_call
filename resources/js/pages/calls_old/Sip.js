import { Janus } from 'janus-gateway';
export default {
    data: () => ({
        callPhone: '',

        failedValidation: {
            callPhone: null
        },

        sip: {
            handle: null,
            localTracks: {},
            localVideos: 0,
            remoteTracks: {},
            remoteVideos: 0,
            registered: false,
            masterId: null,
            incoming: null,
            incomingCalls: {},
            incomingCallsList: [],
            online: false,
            incomingUsers: {},
        },

        handset: '',
    }),
    methods: {
        sipAttachPlugin() {
            let that = this;
            this.janus.attach({
                plugin: "janus.plugin.sip",
                opaqueId: "sip-"+Janus.randomString(12),
                success: function(pluginHandle) {
                    that.sip.handle = pluginHandle;
                    Janus.log("Plugin attached! (" + that.sip.handle.getPlugin() + ", id=" + that.sip.handle.getId() + ")");
                    that.sipRegister();
                },
                error: function(error) {
                    Janus.error("  -- Error attaching plugin...", error);
                    that.onError("  -- Error attaching plugin... " + error)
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
                        if (!that.sip.registered) {
                            //
                        } else {
                            // Reset status
                            that.sip.handle.hangup();
                        }
                        that.onError(error);
                        return;
                    }
                    var callId = msg["call_id"];
                    var result = msg["result"];
                    if (result && result["event"]) {
                        var event = result["event"];
                        if (event === 'registration_failed') {
                            Janus.warn("Registration failed: " + result["code"] + " " + result["reason"]);
                            that.onError(result["code"] + " " + result["reason"]);
                            return;
                        }
                        if (event === 'registered') {
                            Janus.log("Successfully registered as " + result["username"] + "!");
                            that.status = "Registered as '" + result["username"] + "'";
                            // TODO Enable buttons to call now
                            if (!that.sip.registered) {
                                that.sip.registered = true;
                                that.sip.masterId = result["master_id"];
                            }
                        } else if (event === 'calling') {
                            Janus.log("Waiting for the peer to answer...");
                        } else if (event === 'incomingcall') {
                            Janus.log("Incoming call from " + result["username"] + "!");
                            that.sip.handle.callId = callId;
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
                            that.status = "Incoming call from " + result["username"] + "!" + transfer + rtpType + extra;
                            let number = '';
                            try {
                                number = /sip:(.*)@.*/g.exec(result["username"])[1];
                            } catch (e) {}
                            that.sip.incomingCalls[number] = {number, result, jsep, offerlessInvite, media: { audio: doAudio, video: doVideo }, callId};
                            if (that.sip.incomingCallsList.filter(incomingCall => incomingCall == number).length == 0) {
                                that.sip.incomingCallsList.push(number);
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
                                            var sipcallAction = (offerlessInvite ? that.sip.handle.createOffer : that.sip.handle.createAnswer);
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
                                                        that.sip.handle.send({ message: body, jsep: jsep });
                                                        $('#call').removeAttr('disabled').html('Hangup')
                                                            .removeClass("btn-success").addClass("btn-danger")
                                                            .unbind('click').click(doHangup);
                                                    },
                                                    error: function(error) {
                                                        Janus.error("WebRTC error:", error);
                                                        that.onError("WebRTC error... " + error.message);
                                                        // Don't keep the caller waiting any longer, but use a 480 instead of the default 486 to clarify the cause
                                                        var body = { request: "decline", code: 480 };
                                                        that.sip.handle.send({ message: body });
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
                                            that.sip.handle.send({ message: body });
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
                                that.sip.handle.handleRemoteJsep({ jsep: jsep, error: that.sipDoHangup });
                            }
                            that.status = "Early media...";
                        } else if (event === 'accepted') {
                            console.log(result);
                            Janus.log(result["username"] + " accepted the call!", jsep);
                            // Call can start, now: handle the remote answer
                            if (jsep) {
                                that.sip.handle.handleRemoteJsep({ jsep: jsep, error: that.sipDoHangup });
                            }
                            that.status = "Call accepted!";
                            that.sip.handle.callId = callId;
                        } else if (event === 'updatingcall') {
                            // We got a re-INVITE: while we may prompt the user (e.g.,
                            // to notify about media changes), to keep things simple
                            // we just accept the update and send an answer right away
                            Janus.log("Got re-INVITE");
                            var doAudio = (jsep.sdp.indexOf("m=audio ") > -1),
                                doVideo = (jsep.sdp.indexOf("m=video ") > -1);
                            that.sip.handle.createAnswer(
                                {
                                    jsep: jsep,
                                    media: { audio: doAudio, video: doVideo },
                                    success: function(jsep) {
                                        Janus.debug("Got SDP " + jsep.type + "! audio=" + doAudio + ", video=" + doVideo + ":", jsep);
                                        var body = { request: "update" };
                                        that.sip.handle.send({ message: body, jsep: jsep });
                                    },
                                    error: function(error) {
                                        Janus.error("WebRTC error:", error);
                                        that.onError("WebRTC error... " + error.message);
                                    }
                                });
                        } else if (event === 'message') {
                            // We got a MESSAGE
                            var sender = result["displayname"] ? result["displayname"] : result["sender"];
                            var content = result["content"];
                            content = content.replace(new RegExp('<', 'g'), '&lt');
                            content = content.replace(new RegExp('>', 'g'), '&gt');
                            that.status = "Message from " + sender;
                        } else if (event === 'info') {
                            // We got an INFO
                            var sender = result["displayname"] ? result["displayname"] : result["sender"];
                            var content = result["content"];
                            content = content.replace(new RegExp('<', 'g'), '&lt');
                            content = content.replace(new RegExp('>', 'g'), '&gt');
                            that.status = "Info from " + sender;
                        } else if (event === 'notify') {
                            // We got a NOTIFY
                            var notify = result["notify"];
                            var content = result["content"];
                            that.status = "Notify (" + notify + ")";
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
                                        if (!that.sip.handle.webrtcStuff.pc) {
                                            // Do it here
                                            $('#peer').val(referTo).attr('disabled', true);
                                            actuallyDoCall(sipcall, referTo, false, referId);
                                        } else {
                                            // We're in a call already, use a helper
                                            var h = -1;
                                            if (Object.keys(helpers).length > 0) {
                                                // See if any of the helpers if available
                                                for(var i in helpers) {
                                                    if (!helpers[i].that.sip.handle.webrtcStuff.pc) {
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
                                        that.sip.handle.send({ message: body });
                                    }
                                });
                        } else*/ if (event === 'hangup') {
                            Janus.log("Call hung up (" + result["code"] + " " + result["reason"] + ")!", result);
                            that.onError(result["code"] + " " + result["reason"]);
                            that.handset = 'green';
                            // Reset status
                            that.sip.handle.hangup();
                            let number = '';
                            try {
                                number = /sip:(.*)@.*/g.exec(result["username"])[1];
                            } catch (e) {
                                number = Object.values(that.sip.incomingCalls).filter(incomingCall => incomingCall.callId == callId)[0].number;
                            }
                            delete that.sip.incomingCalls[number];
                            that.sip.incomingCallsList = that.sip.incomingCallsList.filter(incomingCall => incomingCall != number);
                            if (that.sip.incomingCallsList.length == 0) {
                                that.handset = '';
                            }
                        } else if (event === 'messagedelivery') {
                            // message delivery status
                            let reason = result["reason"];
                            let code = result["code"];
                            let callid = msg['call_id'];
                            if (code == 200) {
                                that.status = `${callid} Delivery Status: ${code} ${reason}`;
                            } else {
                                that.onError(`${callid} Delivery Status: ${code} ${reason}`);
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
                        var stream = that.sip.localTracks[trackId];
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
                        delete that.sip.localTracks[trackId];
                        return;
                    }
                    // If we're here, a new track was added
                    var stream = that.sip.localTracks[trackId];
                    if (stream) {
                        // We've been here already
                        return;
                    }
                    if (that.sip.handle.webrtcStuff.pc.iceConnectionState !== "completed" &&
                            that.sip.handle.webrtcStuff.pc.iceConnectionState !== "connected") {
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
                        var stream = that.sip.remoteTracks[mid];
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
                        delete that.sip.remoteTracks[mid];
                        return;
                    }

                    if (track.kind === "audio") {
                        // New audio track: create a stream out of it, and use a hidden <audio> element
                        stream = new MediaStream();
                        stream.addTrack(track.clone());
                        that.sip.remoteTracks[mid] = stream;
                        Janus.log("Created remote audio stream:", stream);
                        /*console.log('MID', mid);
                        console.log('MID', 'peervideom' + stream.id);
                        console.log('MID', that.sip.remoteTracks);*/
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
                    if (that.sip.handle)
                        that.sip.handle.callId = null;
                    that.sip.localTracks = {};
                    that.sip.localVideos = 0;
                    that.sip.remoteTracks = {};
                    that.sip.remoteVideos = 0;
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
                    this.sip.handle.send({ message: register });

                    clearInterval(userTimerId);
                }
            }, 500);
        },
        sipHangup(call = {}) {
            delete this.sip.incomingCalls[call.number];
            this.sip.incomingCallsList = this.sip.incomingCallsList.filter(incomingCall => incomingCall.number != call.number);
            if (this.sip.incomingCallsList.length == 0) {
                this.handset = '';
            }
        },
        sipAnswer(call = {}) {
            let that = this;
            var sipcallAction = (call.offerlessInvite ? that.sip.handle.createOffer : that.sip.handle.createAnswer);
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
                        that.sip.handle.send({ message: body, jsep: jsep });
                        that.handset = 'red';
                    },
                    error: function(error) {
                        Janus.error("WebRTC error:", error);
                        that.onError("WebRTC error... " + error.message);
                        // Don't keep the caller waiting any longer, but use a 480 instead of the default 486 to clarify the cause
                        var body = { request: "decline", code: 480 };
                        that.sip.handle.send({ message: body });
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
                that.onError('Please insert a valid SIP address (e.g., sip:pluto@example.com)');
                return;
            }
            if(username.indexOf("sip:") != 0 || username.indexOf("@") < 0) {
               that.onError('Please insert a valid SIP address (e.g., sip:pluto@example.com)');
                return;
            }
            // Call this URI
            Janus.log("This is a SIP audio call");
            that.sipActuallyDoCall(that.sip.handle, username, false);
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
                        that.onError("WebRTC error... " + error.message);
                    }
                });
        },
        sipDoHangup() {
            // Hangup a call (on the main session or one of the helpers)
            var hangup = { request: "hangup" };
            this.sip.handle.send({ message: hangup });
            this.sip.handle.hangup();
        },
        checkPhone() {
            this.failedValidation.callPhone = !/^[\d]{11}$/.test(this.callPhone) ? true : false;
            this.handset = this.failedValidation.callPhone ? '' : 'green';
        },
        sipGetUserByPhone() {
            let that = this;
            //that.$set(that.sip.incomingUsers, phoneUser.number, {});
            that.axios.get('/user/find?number=' + that.sip.incomingCallsList[0])
            .then(response => {
                if (response.data.data.length) {
                    let phoneUser = response.data.data[0];
                    that.$set(that.sip.incomingUsers, that.sip.incomingCallsList[0], phoneUser);
                }
            });
        }
    }
}