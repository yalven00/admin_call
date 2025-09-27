<template>
    <div>
        <janus-recordplay
            :janus-url="janusUrl" 
            ref="recordplay" 
            @localVideo="showVideo" 
            @remoteAudio="showAudio"
            @remoteVideo="showVideo"
            @recordingId="updateRecordingId" 
        />
        <button v-if="recording && !pause" @click="pauseRecording"><v-icon>pause</v-icon> пауза</button>
        <button v-if="recording && pause" @click="pauseRecording"><v-icon>pause_circle</v-icon> возобновить</button>
        <button v-if="recording" @click="stop"><v-icon>stop</v-icon> остановить</button>
        <button v-else @click="startRecording"><v-icon>radio_button_checked</v-icon> записать</button>
        <div style="max-width: 400px;">
            <v-text-field 
            v-model="recordingId"
            placeholder="recording id"
            clearable
            >
                <button slot="append" @click="startPlayout"><v-icon>play_arrow</v-icon> воспроизвести</button>
            </v-text-field>
        </div>
        <br>
        <audio class="hide" id="showaudio" autoplay playsinline/>
        <video class="rounded centered" id="showvideo" width="640" height="480" autoplay playsinline/>
    </div>
</template>

<script>
import { mapGetters, mapState, mapActions } from 'vuex'
import { Janus } from 'janus-gateway';
export default {
    props: ['janusUrl'],
    data: () => ({
        pause: false,
        recording: false,
        audioStream: null,
        videoStream: null,
        localVideo: null,
        recordingId: '',
        playlist: ['2287327415500433'],
    }),
    mounted() {
    },
    components: {
        'janus-recordplay': require('@/components/janus/JanusRecordplay.vue').default,
    },
    computed: {
        /*...mapGetters('recordplay', {
            recording: 'recording',
        }),*/
    },
    methods: {
        startRecording() {
            if (!this.recording) {
                this.$refs.recordplay.startRecording();
            }
            this.recording = true;
        },
        stop() {
            if (this.recording) {
                this.$refs.recordplay.stop();
            }
            this.recording = false;
            this.videoStream = null;
            this.localVideo = null;
            Janus.attachMediaStream(document.getElementById('showvideo'), null);
        },
        pauseRecording() {
            this.pause = !this.pause;
            this.$refs.recordplay.pauseRecording(this.pause);
        },
        startPlayout() {
            this.$refs.recordplay.startPlayout(this.recordingId);
        },
        showAudio(stream) {
            this.audioStream = stream;
            Janus.attachMediaStream(document.getElementById('showaudio'), stream);
        },
        showVideo(stream) {
            this.videoStream = stream;
            Janus.attachMediaStream(document.getElementById('showvideo'), stream);
        },
        updateRecordingId(recordingId) {
            this.recordingId = recordingId;
        },
    },
}
</script>