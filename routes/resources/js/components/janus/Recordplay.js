import { Janus } from 'janus-gateway';
import { mapGetters } from 'vuex'
export default {
    data: () => ({
        handle: null,

        opaqueId: "recordplay-"+Janus.randomString(12),
    
        localTracks: {}, localVideos: 0,
        remoteTracks: {}, remoteVideos: 0,
        spinner: null,
        bandwidth: 1024 * 1024,
    
        myname: null,
        recording: false,
        playing: false,
        recordingId: null,
        selectedRecording: null,
        selectedRecordingInfo: null,

        acodec: null,
        vcodec: null,
        vprofile: null,
        doSimulcast: false,
        doOpusred: false,
        recordData: null,
    
        /*acodec = (getQueryStringValue("acodec") !== "" ? getQueryStringValue("acodec") : null);
        vcodec = (getQueryStringValue("vcodec") !== "" ? getQueryStringValue("vcodec") : null);
        vprofile = (getQueryStringValue("vprofile") !== "" ? getQueryStringValue("vprofile") : null);
        doSimulcast = (getQueryStringValue("simulcast") === "yes" || getQueryStringValue("simulcast") === "true");
        doOpusred = (getQueryStringValue("opusred") === "yes" || getQueryStringValue("opusred") === "true");
        recordData = (getQueryStringValue("data") !== "" ? getQueryStringValue("data") : null);
        if(recordData !== "text" && recordData !== "binary")
            recordData = null;*/
    }),
    computed: {
        ...mapGetters('janus', {
            connect: 'connect',
        }),
    },
    methods: {
        rpAttachPlugin() {
            let that = this;
            this.connect.attach(
                {
                    plugin: "janus.plugin.recordplay",
                    opaqueId: that.opaqueId,
                    success: function(pluginHandle) {
                        //$('#details').remove();
                        that.handle = pluginHandle;
                        Janus.log("Plugin attached! (" + that.handle.getPlugin() + ", id=" + that.handle.getId() + ")");
                        /*// Prepare the name prompt
                        $('#recordplay').removeClass('hide').show();
                        $('#start').removeAttr('disabled').html("Stop")
                            .click(function() {
                                $(this).attr('disabled', true);
                                janus.destroy();
                            });*/
                        that.updateRecsList();
                    },
                    error: function(error) {
                        Janus.error("  -- Error attaching plugin...", error);
                        that.setError("  -- Error attaching plugin... " + error);
                    },
                    consentDialog: function(on) {
                        Janus.debug("Consent dialog should be " + (on ? "on" : "off") + " now");
                        if(on) {
                            // Darken screen and show hint
                            /*$.blockUI({
                                message: '<div><img src="up_arrow.png"/></div>',
                                css: {
                                    border: 'none',
                                    padding: '15px',
                                    backgroundColor: 'transparent',
                                    color: '#aaa',
                                    top: '10px',
                                    left: (navigator.mozGetUserMedia ? '-100px' : '300px')
                                } });*/
                        } else {
                            // Restore screen
                            //$.unblockUI();
                        }
                    },
                    iceState: function(state) {
                        Janus.log("ICE state changed to " + state);
                    },
                    mediaState: function(medium, on, mid) {
                        Janus.log("Janus " + (on ? "started" : "stopped") + " receiving our " + medium + " (mid=" + mid + ")");
                    },
                    webrtcState: function(on) {
                        Janus.log("Janus says our WebRTC PeerConnection is " + (on ? "up" : "down") + " now");
                        //$("#videobox").parent().unblock();
                    },
                    slowLink: function(uplink, lost, mid) {
                        Janus.warn("Janus reports problems " + (uplink ? "sending" : "receiving") +
                            " packets on mid " + mid + " (" + lost + " lost packets)");
                    },
                    onmessage: function(msg, jsep) {
                        Janus.debug(" ::: Got a message :::", msg);
                        var result = msg["result"];
                        if(result) {
                            if(result["status"]) {
                                var event = result["status"];
                                if(event === 'preparing' || event === 'refreshing') {
                                    Janus.log("Preparing the recording playout");
                                    that.handle.createAnswer(
                                        {
                                            jsep: jsep,
                                            media: { audioSend: false, videoSend: false, data: true },	// We want recvonly audio/video
                                            success: function(jsep) {
                                                Janus.debug("Got SDP!", jsep);
                                                var body = { request: "start" };
                                                that.handle.send({ message: body, jsep: jsep });
                                            },
                                            error: function(error) {
                                                Janus.error("WebRTC error:", error);
                                                that.setError("WebRTC error... " + error.message);
                                            }
                                        });
                                    if(result["warning"])
                                        that.setError(result["warning"]);
                                } else if(event === 'recording') {
                                    // Got an ANSWER to our recording OFFER
                                    if(jsep)
                                        that.handle.handleRemoteJsep({ jsep: jsep });
                                    var id = result["id"];
                                    if(id) {
                                        Janus.log("The ID of the current recording is " + id);
                                        that.recordingId = id;
                                        that.$emit('recordingId', that.recordingId);
                                    }
                                } else if(event === 'playing') {
                                    Janus.log("Playout has started!");
                                } else if(event === 'stopped') {
                                    Janus.log("Session has stopped!");
                                    var id = result["id"];
                                    if(that.recordingId) {
                                        if(that.recordingId !== id) {
                                            Janus.warn("Not a stop to our recording?");
                                            return;
                                        }
                                        that.setError("Recording completed! Check the list of recordings to replay it.");
                                    }
                                    if(that.selectedRecording) {
                                        if(that.selectedRecording !== id) {
                                            Janus.warn("Not a stop to our playout?");
                                            return;
                                        }
                                    }
                                    // FIXME Reset status
                                    /*$('#videobox').empty();
                                    $('#video').hide();*/
                                    that.recordingId = null;
                                    that.recording = false;
                                    that.playing = false;
                                    that.handle.hangup();
                                    /*$('#record').removeAttr('disabled').click(startRecording);
                                    $('#play').removeAttr('disabled').click(startPlayout);
                                    $('#list').removeAttr('disabled').click(that.updateRecsList);
                                    $('#recset').removeAttr('disabled');
                                    $('#recslist').removeAttr('disabled');*/
                                    that.updateRecsList();
                                }
                            }
                        } else {
                            // FIXME Error?
                            var error = msg["error"];
                            that.setError(error);
                            // FIXME Reset status
                            /*$('#videobox').empty();
                            $('#video').hide();*/
                            that.recording = false;
                            that.playing = false;
                            that.handle.hangup();
                            /*$('#record').removeAttr('disabled').click(startRecording);
                            $('#play').removeAttr('disabled').click(startPlayout);
                            $('#list').removeAttr('disabled').click(that.updateRecsList);
                            $('#recset').removeAttr('disabled');
                            $('#recslist').removeAttr('disabled');*/
                            that.updateRecsList();
                        }
                    },
                    onlocaltrack: function(track, on) {
                        if(that.playing === true)
                            return;
                        Janus.debug("Local track " + (on ? "added" : "removed") + ":", track);
                        // We use the track ID as name of the element, but it may contain invalid characters
                        var trackId = track.id.replace(/[{}]/g, "");
                        if(!on) {
                            // Track removed, get rid of the stream and the rendering
                            var stream = that.localTracks[trackId];
                            if(stream) {
                                try {
                                    var tracks = stream.getTracks();
                                    for(var i in tracks) {
                                        var mst = tracks[i];
                                        if(mst)
                                            mst.stop();
                                    }
                                } catch(e) {}
                            }
                            if(track.kind === "video") {
                                //$('#thevideo' + trackId).remove();
                                that.localVideos--;
                                if(that.localVideos === 0) {
                                    // No video, at least for now: show a placeholder
                                    /*if($('#videobox .no-video-container').length === 0) {
                                        $('#videobox').append(
                                            '<div class="no-video-container">' +
                                                '<i class="fa fa-video-camera fa-5 no-video-icon"></i>' +
                                                '<span class="no-video-text">No webcam available</span>' +
                                            '</div>');
                                    }*/
                                }
                            }
                            delete that.localTracks[trackId];
                            return;
                        }
                        // If we're here, a new track was added
                        var stream = that.localTracks[trackId];
                        if(stream) {
                            // We've been here already
                            return;
                        }
                        /*$('#videotitle').html("Recording...");
                        $('#stop').unbind('click').click(stop);
                        $('#video').removeClass('hide').show();
                        if($('#videobox video').length === 0) {
                            $('#videos').removeClass('hide').show();
                        }*/
                        if(track.kind === "audio") {
                            // We ignore local audio tracks, they'd generate echo anyway
                            if(that.localVideos === 0) {
                                // No video, at least for now: show a placeholder
                                /*if($('#videobox .no-video-container').length === 0) {
                                    $('#videobox').append(
                                        '<div class="no-video-container">' +
                                            '<i class="fa fa-video-camera fa-5 no-video-icon"></i>' +
                                            '<span class="no-video-text">No webcam available</span>' +
                                        '</div>');
                                }*/
                            }
                        } else {
                            // New video track: create a stream out of it
                            that.localVideos++;
                            //$('#videobox .no-video-container').remove();
                            stream = new MediaStream();
                            stream.addTrack(track.clone());
                            that.localTracks[trackId] = stream;
                            Janus.log("Created local stream:", stream);
                            that.$emit('localVideo', stream);
                            //$('#videobox').append('<video class="rounded centered" id="thevideo' + trackId + '" width="100%" height="100%" autoplay playsinline muted="muted"/>');
                            //Janus.attachMediaStream($('#thevideo' + trackId).get(0), stream);
                        }
                        if(that.handle.webrtcStuff.pc.iceConnectionState !== "completed" &&
                                that.handle.webrtcStuff.pc.iceConnectionState !== "connected") {
                            /*$("#videobox").parent().block({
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
                        if(that.playing === false)
                            return;
                        Janus.debug("Remote track (mid=" + mid + ") " + (on ? "added" : "removed") + ":", track);
                        if(!on) {
                            // Track removed, get rid of the stream and the rendering
                            var stream = that.remoteTracks[mid];
                            if(stream) {
                                try {
                                    var tracks = stream.getTracks();
                                    for(var i in tracks) {
                                        var mst = tracks[i];
                                        if(mst)
                                            mst.stop();
                                    }
                                } catch(e) {}
                            }
                            //$('#thevideo' + mid).remove();
                            if(track.kind === "video") {
                                that.remoteVideos--;
                                if(that.remoteVideos === 0) {
                                    // No video, at least for now: show a placeholder
                                    /*if($('#videobox .no-video-container').length === 0) {
                                        $('#videobox').append(
                                            '<div class="no-video-container">' +
                                                '<i class="fa fa-video-camera fa-5 no-video-icon"></i>' +
                                                '<span class="no-video-text">No remote video available</span>' +
                                            '</div>');
                                    }*/
                                }
                            }
                            delete that.remoteTracks[mid];
                            return;
                        }
                        // If we're here, a new track was added
                        /*if($('#videobox audio').length === 0 && $('#videobox video').length === 0) {
                            $('#videotitle').html(that.selectedRecordingInfo);
                            $('#stop').unbind('click').click(stop);
                            $('#video').removeClass('hide').show();
                        }*/
                        if(track.kind === "audio") {
                            // New audio track: create a stream out of it, and use a hidden <audio> element
                            stream = new MediaStream();
                            stream.addTrack(track.clone());
                            that.remoteTracks[mid] = stream;
                            Janus.log("Created remote audio stream:", stream);
                            //$('#videobox').append('<audio class="hide" id="thevideo' + mid + '" autoplay playsinline/>');
                            that.$emit('remoteAudio', stream);
                            //Janus.attachMediaStream($('#thevideo' + mid).get(0), stream);
                            if(that.remoteVideos === 0) {
                                // No video, at least for now: show a placeholder
                                /*if($('#videobox .no-video-container').length === 0) {
                                    $('#videobox').append(
                                        '<div class="no-video-container">' +
                                            '<i class="fa fa-video-camera fa-5 no-video-icon"></i>' +
                                            '<span class="no-video-text">No remote video available</span>' +
                                        '</div>');
                                }*/
                            }
                        } else {
                            // New video track: create a stream out of it
                            that.remoteVideos++;
                            //$('#videobox .no-video-container').remove();
                            stream = new MediaStream();
                            stream.addTrack(track.clone());
                            that.remoteTracks[mid] = stream;
                            Janus.log("Created remote video stream:", stream);
                            that.$emit('remoteVideo', stream);
                            //$('#videobox').append('<video class="rounded centered" id="thevideo' + mid + '" width="100%" height="100%" autoplay playsinline/>');
                            //Janus.attachMediaStream($('#thevideo' + mid).get(0), stream);
                            /*if($('#curres').length === 0) {
                                $('#videobox').append(
                                    '<span class="label label-primary" id="curres' +'" style="position: absolute; bottom: 0px; left: 0px; margin: 15px;"></span>' +
                                    '<span class="label label-info" id="curbw' +'" style="position: absolute; bottom: 0px; right: 0px; margin: 15px;"></span>');
                                $('#thevideo' + mid).bind("playing", function () {
                                    var width = this.videoWidth;
                                    var height = this.videoHeight;
                                    $('#curres').text(width + 'x' + height);
                                });
                                that.handle.bitrateTimer = setInterval(function() {
                                    // Display updated bitrate, if supported
                                    var bitrate = that.handle.getBitrate();
                                    $('#curbw').text(bitrate);
                                    var video = $('video').get(0);
                                    var width = video.videoWidth;
                                    var height = video.videoHeight;
                                    if(width > 0 && height > 0)
                                        $('#curres').text(width + 'x' + height);
                                }, 1000);
                            }*/
                        }
                    },
                    ondataopen: function(data) {
                        Janus.log("The DataChannel is available!");
                        //$('#datafield').parent().removeClass('hide');
                        if(that.playing === false) {
                            // We're recording, use this field to send data
                            /*$('#datafield').attr('placeholder', 'Write a message to record');
                            $('#datafield').removeAttr('disabled');*/
                        }
                    },
                    ondata: function(data) {
                        Janus.debug("We got data from the DataChannel!", data);
                        /*if(that.playing === true)
                            $('#datafield').val(data);*/
                    },
                    oncleanup: function() {
                        Janus.log(" ::: Got a cleanup notification :::");
                        // FIXME Reset status
                        //$('#waitingvideo').remove();
                        if(that.spinner)
                            that.spinner.stop();
                        that.spinner = null;
                        if(that.handle.bitrateTimer)
                            clearInterval(that.handle.bitrateTimer);
                        delete that.handle.bitrateTimer;
                        /*$('#videobox').empty();
                        $("#videobox").parent().unblock();
                        $('#video').hide();
                        $('#datafield').attr('disabled', true).attr('placeholder', '').val('');
                        $('#datafield').parent().addClass('hide');*/
                        that.recording = false;
                        that.playing = false;
                        /*$('#record').removeAttr('disabled').click(startRecording);
                        $('#play').removeAttr('disabled').click(startPlayout);
                        $('#list').removeAttr('disabled').click(that.updateRecsList);
                        $('#recset').removeAttr('disabled');
                        $('#recslist').removeAttr('disabled');*/
                        that.localTracks = {};
                        that.localVideos = 0;
                        that.remoteTracks = {};
                        that.remoteVideos = 0;
                        that.updateRecsList();
                    }
                });
        },
        checkEnter(event) {
            let that = this;
            var theCode = event.keyCode ? event.keyCode : event.which ? event.which : event.charCode;
            if(theCode == 13) {
                that.sendData();
                return false;
            } else {
                return true;
            }
        },
        sendData(data = '') {
            let that = this;
            if(data === "") {
                that.setError('Insert a message to send on the DataChannel');
                return;
            }
            that.handle.data({
                text: data,
                error: function(reason) { that.setError(reason); },
                success: function() { /*$('#datafield').val('');*/ },
            });
        },
        updateRecsList() {
            let that = this;
            /*$('#list').unbind('click');
            $('#update-list').addClass('fa-spin');*/
            var body = { request: "list" };
            Janus.debug("Sending message:", body);
            that.handle.send({ message: body, success: function(result) {
                /*setTimeout(function() {
                    $('#list').click(updateRecsList);
                    $('#update-list').removeClass('fa-spin');
                }, 500);*/
                if(!result) {
                    that.setError("Got no response to our query for available recordings");
                    return;
                }
                if(result["list"]) {
                    /*$('#recslist').empty();
                    $('#record').removeAttr('disabled').click(startRecording);
                    $('#list').removeAttr('disabled').click(updateRecsList);*/
                    var list = result["list"];
                    list.sort(function(a, b) {return (a["date"] < b["date"]) ? 1 : ((b["date"] < a["date"]) ? -1 : 0);} );
                    Janus.debug("Got a list of available recordings:", list);
                    for(var mp in list) {
                        Janus.debug("  >> [" + list[mp]["id"] + "] " + list[mp]["name"] + " (" + list[mp]["date"] + ")");
                        //$('#recslist').append("<li><a href='#' id='" + list[mp]["id"] + "'>" + escapeXmlTags(list[mp]["name"]) + " [" + list[mp]["date"] + "]" + "</a></li>");
                    }
                    /*$('#recslist a').unbind('click').click(function() {
                        selectedRecording = $(this).attr("id");
                        selectedRecordingInfo = escapeXmlTags($(this).text());
                        $('#recset').html($(this).html()).parent().removeClass('open');
                        $('#play').removeAttr('disabled').click(startPlayout);
                        return false;
                    });*/
                }
            }});
        },
        pauseRecording(isPause = true) {
            let that = this;
            if(isPause) {
                that.handle.send({message: {request: 'pause'}});
            } else {
                that.handle.send({message: {request: 'resume'}});
            }
        },
        startRecording(onlyAudio = false) {
            let that = this;
            if(that.recording)
                return;
            // Start a recording
            that.recording = true;
            that.playing = false;

            that.lastname = 'record_' + (new Date()).getTime();

            // bitrate and keyframe interval can be set at any time:
                // before, after, during recording
            that.handle.send({
                message: {
                    request: 'configure',
                    'video-bitrate-max': that.bandwidth,		// a quarter megabit
                    'video-keyframe-interval': 15000	// 15 seconds
                }
            });

            that.handle.createOffer(
                {
                    // By default, it's sendrecv for audio and video... no datachannels,
                    // unless we've passed the query string argument to record those too
                    media: Object.assign({ data: (that.recordData != null) }, onlyAudio ? { videoSend: false } : {}),
                    // If you want to test simulcasting (Chrome and Firefox only), then
                    // pass a ?simulcast=true when opening this demo page: it will turn
                    // the following 'simulcast' property to pass to janus.js to true
                    simulcast: that.doSimulcast,
                    success: function(jsep) {
                        Janus.debug("Got SDP!", jsep);
                        var body = { request: "record", name: that.lastname };
                        // We can try and force a specific codec, by telling the plugin what we'd prefer
                        // For simplicity, you can set it via a query string (e.g., ?vcodec=vp9)
                        if(that.acodec)
                            body["audiocodec"] = that.acodec;
                        if(that.vcodec)
                            body["videocodec"] = that.vcodec;
                        if (onlyAudio)
                            body["videocodec"] = 'none';
                        // For the codecs that support them (VP9 and H.264) you can specify a codec
                        // profile as well (e.g., ?vprofile=2 for VP9, or ?vprofile=42e01f for H.264)
                        if(that.vprofile)
                            body["videoprofile"] = that.vprofile;
                        // You can use RED for Opus, if the browser supports it
                        if(that.doOpusred)
                            body["opusred"] = true;
                        // If we're going to send binary data, let's tell the plugin
                        if(that.recordData === "binary")
                            body["textdata"] = false;
                            that.handle.send({ message: body, jsep: jsep });
                    },
                    error: function(error) {
                        Janus.error("WebRTC error...", error);
                        that.setError("WebRTC error... " + error.message);
                        that.handle.hangup();
                    }
                });
            /*$('#pause-resume').unbind('click').on('click', function() {
                if($(this).text() === 'Pause') {
                    that.handle.send({message: {request: 'pause'}});
                    $(this).text('Resume');
                } else {
                    that.handle.send({message: {request: 'resume'}});
                    $(this).text('Pause');
                }
            });*/
            /*bootbox.prompt("Insert a name for the recording (e.g., John Smith says hello)", function(result) {
                if(!result) {
                    recording = false;
                    return;
                }
                myname = result;
                $('#record').unbind('click').attr('disabled', true);
                $('#play').unbind('click').attr('disabled', true);
                $('#list').unbind('click').attr('disabled', true);
                $('#recset').attr('disabled', true);
                $('#recslist').attr('disabled', true);
                $('#pause-resume').removeClass('hide');
        
                // bitrate and keyframe interval can be set at any time:
                // before, after, during recording
                that.handle.send({
                    message: {
                        request: 'configure',
                        'video-bitrate-max': bandwidth,		// a quarter megabit
                        'video-keyframe-interval': 15000	// 15 seconds
                    }
                });
        
                that.handle.createOffer(
                    {
                        // By default, it's sendrecv for audio and video... no datachannels,
                        // unless we've passed the query string argument to record those too
                        media: { data: (recordData != null) },
                        // If you want to test simulcasting (Chrome and Firefox only), then
                        // pass a ?simulcast=true when opening this demo page: it will turn
                        // the following 'simulcast' property to pass to janus.js to true
                        simulcast: doSimulcast,
                        success: function(jsep) {
                            Janus.debug("Got SDP!", jsep);
                            var body = { request: "record", name: myname };
                            // We can try and force a specific codec, by telling the plugin what we'd prefer
                            // For simplicity, you can set it via a query string (e.g., ?vcodec=vp9)
                            if(acodec)
                                body["audiocodec"] = acodec;
                            if(vcodec)
                                body["videocodec"] = vcodec;
                            // For the codecs that support them (VP9 and H.264) you can specify a codec
                            // profile as well (e.g., ?vprofile=2 for VP9, or ?vprofile=42e01f for H.264)
                            if(vprofile)
                                body["videoprofile"] = vprofile;
                            // You can use RED for Opus, if the browser supports it
                            if(doOpusred)
                                body["opusred"] = true;
                            // If we're going to send binary data, let's tell the plugin
                            if(recordData === "binary")
                                body["textdata"] = false;
                                that.handle.send({ message: body, jsep: jsep });
                        },
                        error: function(error) {
                            Janus.error("WebRTC error...", error);
                            that.setError("WebRTC error... " + error.message);
                            that.handle.hangup();
                        }
                    });
                $('#pause-resume').unbind('click').on('click', function() {
                    if($(this).text() === 'Pause') {
                        that.handle.send({message: {request: 'pause'}});
                        $(this).text('Resume');
                    } else {
                        that.handle.send({message: {request: 'resume'}});
                        $(this).text('Pause');
                    }
                });
            });*/
        },
        startPlayout(selectedRecording) {
            let that = this;
            if(that.playing)
                return;
            // Start a playout
            that.recording = false;
            that.playing = true;
            if(!selectedRecording) {
                that.playing = false;
                return;
            }
            /*$('#record').unbind('click').attr('disabled', true);
            $('#play').unbind('click').attr('disabled', true);
            $('#list').unbind('click').attr('disabled', true);
            $('#recset').attr('disabled', true);
            $('#recslist').attr('disabled', true);
            $('#pause-resume').addClass('hide');*/
            var play = { request: "play", id: parseInt(selectedRecording) };
            that.handle.send({ message: play });
        },
        stop() {
            let that = this;
            // Stop a recording/playout
            //$('#stop').unbind('click');
            var stop = { request: "stop" };
            that.handle.send({ message: stop });
            that.handle.hangup();
        },
    },
}