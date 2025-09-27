<template>
    <div class="call-modal" :class="{modal: !fullscreen, 'extended-modal': fullscreen}">
        <janus-recordplay
            :janus-url="modalData.janusUrl" 
            ref="recordplay"
            @remoteAudio="showStream"
            @remoteVideo="showStream"
            @localVideo="showWebcam"
            @recordingId="updateRecordingId"
        />
        <div class="call-modal__top">
            <div class="call-modal__top-button-list">
                <button class="btn__not-bg open-all-window tooltipe-hover" @click="fullscreen = !fullscreen"><i :class="{'icon-focus': !fullscreen, 'icon-compress': fullscreen}"></i> <span class="tooltipe">{{ fullscreen ? 'Свернуть в окно' : 'Развернуть на весь экран' }}</span></button>
                <button class="btn__not-bg tooltipe-hover" @click="close()"><i class="icon-times"></i><span class="tooltipe">Закрыть</span></button>
            </div>
        </div>
        <div class="call-modal__content call-modal__content__tet">

            <div class="call-modal__content__user-1">
                <div v-if="modalData.record && modalData.onlyAudio">аудио</div>
                <video v-else-if="modalData.record"
                    height="277" width="548"
                    autoplay
                    playsinline
                    :id="'webcam'"
                ></video>
                <audio v-else-if="modalData.onlyAudio && modalData.recordingId"
                    autoplay
                    :id="'video_' + modalData.recordingId"
                    @ended="stop(modalData.recordingId)"
                ></audio>
                <video v-else-if="modalData.recordingId"
                    height="277" width="548"
                    autoplay
                    :id="'video_' + modalData.recordingId"
                    @ended="stop(modalData.recordingId)"
                ></video>
            </div>
        </div>
        <div class="call-modal__bottom">
            <div class="call-modal__bottom-button-list">
                <button class="btn__not-bg btn__action" v-if="!modalData.record && !playing" :class="{'btn__not-bg__active': playing}" @click="play(modalData.recordingId)"><i class="material-icons">play_arrow</i></button>
                <button class="btn__not-bg btn__action" v-if="modalData.record && !recording" :class="{'btn__not-bg__active': recording}" @click="record"><i class="material-icons">radio_button_checked</i></button>
                <button class="btn__not-bg call-close" v-if="playing || recording" @click="stop(modalData.recordingId)"><i class="material-icons">stop</i></button>
            </div>
        </div>
    </div>
</template>

<script>
//import { mapGetters, mapState, mapActions } from 'vuex'
import { Janus } from 'janus-gateway';
export default {
    props: ['modalData'],
    data: () => ({
        recordingId: null,
        playing: false,
        recording: false,
        fullscreen: false,
    }),
    components: {
        'janus-recordplay': require('@/components/janus/JanusRecordplay.vue').default,
    },
    methods: {
        close() {
            bus.$emit('hide-modal');
        },
        play(recordingId = '') {
            this.recordingId = recordingId;
            this.stop(recordingId);
            if (!document.getElementById('video_' + recordingId).srcObject) {
                setTimeout(() => {
                    this.$refs.recordplay.startPlayout(recordingId);
                }, 1000);
                this.playing = true;
            }
        },
        stop(recordingId = '') {
            if (this.playing) {
                document.getElementById('video_' + recordingId).srcObject = null;
                this.playing = false;
            } else if (this.recording) {
                if (!this.modalData.onlyAudio) {
                    document.getElementById('webcam').srcObject = null;
                }
                this.recording = false;
                //bus.$emit('send-record', '<!--' + (this.modalData.onlyAudio ? 'audio' : 'video') + '_' + this.recordingId + '-->');
                bus.$emit('send-record', {onlyAudio: this.modalData.onlyAudio, recordingId: this.recordingId});
            }
            this.$refs.recordplay.stop();
        },
        record() {
            if (!this.recording) {
                this.$refs.recordplay.startRecording(this.modalData.onlyAudio);
            }
            this.recording = true;
        },
        showStream(stream) {
            let that = this;
            if (!document.getElementById('video_' + that.recordingId).srcObject) {
                document.getElementById('video_' + that.recordingId).srcObject = stream;
            } else {
                stream.getTracks().forEach(function(track) {
                    document.getElementById('video_' + that.recordingId).srcObject.addTrack(track.clone());
                });
            }
        },
        showWebcam(stream) {
            setTimeout(() => {
                Janus.attachMediaStream(document.getElementById('webcam'), stream);
            }, 500);
        },
        updateRecordingId(recordingId) {
            this.recordingId = recordingId;
        },
    },
    computed: {
    },
    watch: {
    },
};
</script>