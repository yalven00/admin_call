<template>
    <div class="call-block-top" v-if="isOpen">
        <i class="icon-phone" aria-hidden="true" @click="opened = true"></i>
        <span class="call-user-info" @click="opened = true">{{ title }}</span>
        <div class="info-group__count" v-if="false"><i class="icon-users-alt"></i> 3</div>
        <!-- <call-timer v-if="callNotification" :started-at="callNotification.created_at || callNotification.updated_at" :span-class="'call-block-top__time'"/> -->
        <button class="call-block-top__close-call" @click="closeWindow">Завершить</button>
        <!-- <button class="call-block-top__close-call" v-if="!join" @click="joinCall">Присоединиться</button> -->
        <!-- <button class="call-block-top__close-call" v-if="join">Завершить</button>
        <button class="call-block-top__close-call" v-else @click="joinCall">Присоединиться</button> -->
        <v-dialog
            v-model="opened"
            persistent
            :fullscreen="isFullscreen"
            transition="dialog-top-transition"
            :title="title"
            width="auto"
            ref="callModal"
            >

            <div class="call-modal call-group extended-modal">
                <div class="call-modal__top">
                    <div class="call-modal__top-button-list">
                        <button @click="opened = false" class="btn__not-bg tooltipe-hover"><i class="icon-square"></i><span class="tooltipe">Свернуть</span></button>
                        <button @click="fullscreen" class="btn__not-bg open-all-window tooltipe-hover"><i class="icon-focus"></i> <span class="tooltipe">Развернуть на весь экран</span></button>
                    </div>
                </div>
                <video-box ref="oneOnOneBox"
                    :isEnabledCamera="isEnabledCamera"
                    :isEnabledScreen="isEnabledScreen"
                    :isEnabledMic="isEnabledMic"
                />
                <!-- <one-on-one-box ref="oneOnOneBox"
                    :isEnabledCamera="isEnabledCamera"
                    :isEnabledScreen="isEnabledScreen"
                    :isEnabledMic="isEnabledMic"
                    v-if="callMode >= 1"/> -->
<!--                <group-room-box v-else/>-->

                <div class="call-modal__bottom">
                    <div class="call-modal__bottom-button-list">
                        <!-- <button v-if="this.calling" @click="toggleScreen"
                                :class="'btn__not-bg btn__action tooltipe-hover ' + (!isEnabledScreen ? 'btn__not-bg__active' : '')"
                                :data-tooltipe="isEnabledScreen ? 'Выключить трансляцию' : 'Включить трансляцию'">
                            <i class="icon-desktop"></i>
                            <span class="tooltipe">
                                {{ isEnabledScreen ? 'Прекратить трансляцию экрана' : 'Транслировать экран' }}
                            </span>
                        </button> -->
                        <button v-if="this.calling" @click="toggleCamera"
                                :class="'btn__not-bg btn__action tooltipe-hover ' + (!isEnabledCamera ? 'btn__not-bg__active' : '')"
                                :data-tooltipe="isEnabledCamera ? 'Выключить камеру' : 'Включить камеру'">
                            <i class="icon-video"></i><span
                            class="tooltipe">{{ isEnabledCamera ? 'Выключить камеру' : 'Включить камеру' }}</span>
                        </button>

                        <button v-if="this.calling" @click="toggleMic"
                                :class="'btn__not-bg btn__action tooltipe-hover ' + (!isEnabledMic ? 'btn__not-bg__active' : '')"
                                :data-tooltipe="isEnabledMic ? 'Выключить звук' : 'Включить звук'">
                            <i class="icon-microphone"></i><span
                            class="tooltipe">{{ isEnabledMic ? 'Выключить звук' : 'Включить звук' }}</span>
                        </button>
                        <button v-if="ring" class="btn__not-bg call-in"><i class="icon-phone" @click="answer"></i></button>
                        <button v-if="ring || calling" class="btn__not-bg call-close">
                            <i class="icon-phone-times" @click="closeWindow"></i>
                        </button>
                    </div>
                </div>
            </div>
        </v-dialog>
        <incoming-audio/>
    </div>
</template>

<script>
import {mapActions, mapGetters} from 'vuex'
import VideoBox from "@/components/call/layouts/VideoBox.vue"
import OneOnOneBox from "@/components/call/layouts/OneOnOneBox.vue"
import GroupRoomBox from "@/components/call/layouts/GroupRoomBox.vue"
import IncomingAudio from "@/components/call/IncomingAudio.vue"
import JsSIPService from "@/services/JsSIP.service";
import moment from 'moment';

function initialState() {
    return {
        isEnabledCamera: false,
        isEnabledScreen: false,
        isEnabledMic: true,
        ringTimer: null,
        talkTimer: null,
        ringTime: 0,
        talkTime: 0,
        isFullscreen: false,
        opened: true,
    };
}
export default {
    components: {
        VideoBox,
        OneOnOneBox,
        GroupRoomBox,
        IncomingAudio
    },
    data() {
        return initialState();
    },
    mounted() {
        bus.$on('opened', opened => {this.opened = opened});
    },
    computed: {
        ...mapGetters({
            windowOpen: 'call/windowOpen',
            callMode: 'call/callMode',
            calling: 'call/calling',
            ring: 'call/ring',
            step: 'call/step',
            error: 'call/error',
            requestType: 'call/requestType',
            session: 'call/session',
            streamRemote: 'call/streamRemote',
            callNumber: 'call/callNumber',
        }),
        title() {
            if (this.requestType === 'outcoming') {
                return "Исходящий звонок"
            } else if (this.requestType === 'incoming') {
                return "Входящий звонок"
            } return this.requestType
        },
        isOpen: {
            get() {
                return this.windowOpen
            },
            set(value) {
                this.closeWindow()
            }
        },
    },
    methods: {
        ...mapActions({
            closeWindow: 'call/closeWindow',
            terminate: 'call/terminate',
            answer: 'call/answer',
            updateCall: 'call/updateCall',
        }),
        fullscreen(){
            this.isFullscreen = !this.isFullscreen;
        },
        toggleCamera: function () {
            this.isEnabledCamera = !this.isEnabledCamera;
            this.isEnabledScreen = false;
        },
        toggleMic: function () {
            this.isEnabledMic = !this.isEnabledMic;
        },
        toggleScreen() {
            this.isEnabledScreen = !this.isEnabledScreen;
            this.isEnabledCamera = false;
        },
        stopStream: function () {
            if (!this.streamRemote.length) {
                bus.$emit('removeSipRoom', this.callNumber);
            }
            const stream = this.$refs.oneOnOneBox?.remoteVideo?.srcObject;
            const tracks = stream ? stream.getTracks() : null;
            tracks ? tracks.forEach((track) => {
                track.stop();
            }) : null;
            //this.$refs.oneOnOneBox.remoteVideo.srcObject = null;
        },
    },
    watch: {
        calling() {
            if (this.calling) {
                this.talkTimer = setInterval(() => {
                    this.talkTime++;
                }, 1000);
            }
        },
        isEnabledCamera() {
            JsSIPService.mute(this.session, {video: true});
        },
        isEnabledMic() {
            JsSIPService.mute(this.session, {audio: true});
        },
        step(step) {
            switch (step) {
                case 'reset':
                    Object.assign(this.$data, initialState());
                    break;
                case 'progress':
                    Object.assign(this.$data, initialState());

                    this.ringTimer = setInterval(() => {
                        this.ringTime++;
                    }, 1000);
                    this.updateCall({status: 3}); // to const ring - 3
                    break;
                case 'user confirmed':
                    break;
                case 'client confirmed': //Case only call out
                    clearInterval(this.ringTimer);
                    this.updateCall({
                        status: 2,
                        ringTime: this.ringTime,
                    });
                    this.ringTime = 0;
                    break;
                case 'ended':
                    clearInterval(this.talkTimer);
                    this.updateCall({
                        status: 5,
                        error: this.error,
                        talkTime: this.talkTime,
                        endTime: moment().format("YYYY-MM-DD HH:mm:ss"),
                    });
                    this.talkTime = 0;

                    this.stopStream();

                    break;
                case 'outcoming failed':
                    clearInterval(this.ringTimer);
                    this.updateCall({
                        status: 4,
                        error: this.error,
                        ringTime: this.ringTime,
                        endTime: moment().format("YYYY-MM-DD HH:mm:ss"),
                    });
                    this.ringTime = 0;

                    this.stopStream();

                    break;
            }
        },
    }
}
</script>

<style scoped>
</style>
