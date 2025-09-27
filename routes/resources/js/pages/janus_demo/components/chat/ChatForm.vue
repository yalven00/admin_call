<template>
    <div>
        <janus-recordplay
            :janus-url="janusUrl" 
            ref="recordplay" 
            @localVideo="showWebcam"
            @recordingId="updateRecordingId"
        />
        <video class="rounded centered" style="position: absolute; bottom: 72px;" :style="hideLocalVideo ? 'display: none;' : ''" :id="'webcam' + chatName" width="100%" autoplay playsinline/>
        <v-text-field v-model="datasend" v-on:keyup.enter="trSendMsg">
            <v-icon slot="prepend">attach_file</v-icon>
            <v-icon slot="append" class="mx-2"
            :color="micColor"
            @mouseover="micIcon('mouseover')"
            @mouseout="micIcon('mouseout')"
            @click="micIcon('click')"
            >{{ mic }}</v-icon>
            <v-icon slot="append" class="mx-2"
            :color="videocamColor"
            @mouseover="videocamIcon('mouseover')"
            @mouseout="videocamIcon('mouseout')"
            @click="videocamIcon('click')"
            >{{ videocam }}</v-icon>
            <v-icon slot="append" class="mx-2" @click="trSendMsg">send</v-icon>
        </v-text-field>
    </div>
</template>

<script>
import { Janus } from 'janus-gateway';
export default {
    props: ['janusUrl', 'chatName'],
    data: () => ({
        datasend: '',

        videocam: 'videocam',
        videocamColor: '',

        mic: 'mic',
        micColor: '',

        hideLocalVideo: true,
        recording: false,
        recordingId: '',
        loadedRecords: {},
    }),
    components: {
        'janus-recordplay': require('@/components/janus/JanusRecordplay.vue').default,
    },
    methods: {
        trSendMsg() {
            this.$emit('trSendMsg', this.datasend);
            this.datasend = '';
        },
        micIcon(event = '') {
            switch (event) {
                case 'mouseover':
                    if (this.micColor == 'red') {
                        this.mic = 'stop';
                    } else {
                        this.mic = 'radio_button_checked';
                    }
                break;
                case 'mouseout':
                    if (this.micColor == 'red') {
                        this.mic = 'radio_button_checked';
                    } else {
                        this.mic = 'mic';
                    }
                break;
                case 'click':
                    if (this.micColor == 'red') {
                        this.mic = 'radio_button_checked';
                        this.micColor = '';
                    } else {
                        this.mic = 'stop';
                        this.micColor = 'red';
                    }
                break;
            }
        },
        videocamIcon(event = '') {
            switch (event) {
                case 'mouseover':
                    if (this.videocamColor == 'red') {
                        this.videocam = 'stop';
                    } else {
                        this.videocam = 'radio_button_checked';
                    }
                break;
                case 'mouseout':
                    if (this.videocamColor == 'red') {
                        this.videocam = 'radio_button_checked';
                    } else {
                        this.videocam = 'videocam';
                    }
                break;
                case 'click':
                    if (this.videocamColor == 'red') {
                        this.videocam = 'radio_button_checked';
                        this.videocamColor = '';
                    } else {
                        this.videocam = 'stop';
                        this.videocamColor = 'red';
                    }
                break;
            }
        },
        startRecording(onlyAudio = false) {
            if (!this.recording) {
                this.$refs.recordplay.startRecording(onlyAudio);
            }
            this.recording = true;
            this.hideLocalVideo = onlyAudio;
        },
        stop(onlyAudio = false) {
            if (this.recording) {
                this.$refs.recordplay.stop();
            }
            this.recording = false;
            Janus.attachMediaStream(document.getElementById('webcam' + this.chatName), null);
            this.hideLocalVideo = true;
            this.$emit('trSendMsg', '<!--' + (onlyAudio ? 'audio' : 'video') + '_' + this.recordingId + '-->');
        },
        showWebcam(stream) {
            Janus.attachMediaStream(document.getElementById('webcam' + this.chatName), stream);
        },
        updateRecordingId(recordingId) {
            this.recordingId = recordingId;
        },
    },
    watch: {
        micColor(color) {
            if (color == 'red') {
                this.startRecording(true);
            } else {
                this.stop(true);
            }
        },
        videocamColor(color) {
            if (color == 'red') {
                this.startRecording();
            } else {
                this.stop();
            }
        },
    },
}
</script>
