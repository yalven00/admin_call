<template>
    <div class="call-modal call-group call-group__small">
        <div class="call-modal__top ">
            <div class="call-modal__top-button-list">
                <button class="btn__not-bg tooltipe-hover">
                    <i class="icon-square"></i><span class="tooltipe">Свернуть</span>
                </button>
                <button class="btn__not-bg open-all-window tooltipe-hover">
                    <i class="icon-focus"></i> <span class="tooltipe">Развернуть на весь экран</span>
                </button>
                <button class="btn__not-bg open-user-list btn__action tooltipe-hover" data-tooltipe="Скрыть участников">
                    <i class="icon-users-alt"></i><span class="tooltipe">Показать участников</span>
                </button>
            </div>
        </div>
        <div class="call-modal__content ">
            <div class="user-call-area">
                <!--                <div class="user-call-area__item">-->
                <!--                    <div class="user-info-block">-->
                <!--                        <div class="user-info-block__avatar__img" style="background-image: url('/img/user.jpeg')"></div>-->
                <!--                        <div class="user-info-block__name">Анастасия Павлова</div>-->
                <!--                    </div>-->
                <!--                </div>-->

                <!--                <video ref="selfView" autoplay muted=true></video>-->


                <!--                <video :src-object.prop.camel="selfView" autoplay></video>-->
                <div class="user-call-area__item">
                    <video v-if="this.isEnabledCamera || this.isEnabledScreen" ref="selfView" autoplay muted="muted"/>
                    <img v-else src="/img/user_call1.jpeg" alt="office.jpeg">
                </div>


                <div class="user-call-area__item user-call-area__item__talk">
                    <video ref="remoteVideo" autoplay></video>

                    <!--                    <img src="/img/user_call.jpg" alt="office.jpeg">-->
                </div>
            </div>
            <div class="call-modal-user-list">
                <div class="info-group-button">
                    <div class="info-group__count"><i class="icon-users-alt"></i> <span
                        class="name-group">Курилка</span> 3 участника
                    </div>
                    <button class="btn__not-bg"><i class="icon-ellipsis-v"></i></button>
                </div>

                <div class="chat-list">

                    <div class="chat_cart chat_cart__no-read">
                        <div class="chat_cart__avatar">
                            <div class="chat_cart__avatar__img" style="background-image: url('/img/user.jpeg')"></div>
                        </div>

                        <div class="chat_cart__avatar__description">
                            <div class="chat_cart__avatar__name">
                                <span class="chat_cart__name">Анастасия Павлова</span>
                            </div>
                        </div>

                        <div class="user-list-indicator">
                            <span class="user-list-indicator__item"><i class="icon-microphone"></i></span>
                        </div>
                    </div>

                    <div class="chat_cart chat_cart__no-read">
                        <div class="chat_cart__avatar">
                            <div class="chat_cart__avatar__img"
                                 style="background-image: url('/img/user_call1.jpeg')"></div>
                        </div>

                        <div class="chat_cart__avatar__description">
                            <div class="chat_cart__avatar__name">
                                <span class="chat_cart__name tooltipe-hover" data-tooltipe="name">Ирина Гурина</span>
                            </div>
                        </div>

                        <div class="user-list-indicator">
                            <span class="user-list-indicator__item"><i class="icon-microphone"></i></span>
                            <span class="user-list-indicator__item"><i class="icon-video"></i></span>
                        </div>
                        <span class="tooltipe tooltipe-name">Ирина Гурина</span>
                    </div>

                    <div class="chat_cart">
                        <div class="chat_cart__avatar talk">
                            <div class="chat_cart__avatar__img"
                                 style="background-image: url('/img/user_call.jpeg')"></div>
                        </div>

                        <div class="chat_cart__avatar__description">
                            <div class="chat_cart__avatar__name">
                                <span class="chat_cart__name">Сергей Бабуришвили</span>
                            </div>
                        </div>

                        <div class="user-list-indicator">
                            <span class="user-list-indicator__item"><i class="icon-microphone"></i></span>
                            <span class="user-list-indicator__item"><i class="icon-video"></i></span>
                        </div>
                    </div>

                </div>
            </div>
        </div>
        <div class="call-modal__bottom">
            <div class="call-modal__bottom-button-list">
                <button v-if="this.calling" @click="toggleScreen"
                        :class="'btn__not-bg btn__action tooltipe-hover ' + (isEnabledScreen ? 'btn__not-bg__active' : '')"
                        :data-tooltipe="isEnabledScreen ? 'Выключить трансляцию' : 'Включить трансляцию'">
                    <i class="icon-desktop"></i><span class="tooltipe">
                    {{ isEnabledScreen ? 'Прекратить трансляцию экрана' : 'Транслировать экран' }}
                </span>
                </button>
                <button v-if="this.calling" @click="toggleCamera"
                        :class="'btn__not-bg btn__action tooltipe-hover ' + (isEnabledCamera ? 'btn__not-bg__active' : '')"
                        :data-tooltipe="isEnabledCamera ? 'Выключить камеру' : 'Включить камеру'">
                    <i class="icon-video"></i><span
                    class="tooltipe">{{ isEnabledCamera ? 'Выключить камеру' : 'Включить камеру' }}</span>
                </button>

                <button v-if="this.calling" @click="toggleMic"
                        :class="'btn__not-bg btn__action tooltipe-hover ' + (isEnabledMic ? 'btn__not-bg__active' : '')"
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
</template>

<script>
import {mapActions, mapGetters} from 'vuex';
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
    };
}

export default {
    components: {},
    data() {
        return initialState();
    },
    computed: {
        ...mapGetters({
            calling: 'call/calling',
            ring: 'call/ring',
            step: 'call/step',
            error: 'call/error',
            requestType: 'call/requestType',
            session: 'call/session',
        }),
    },
    methods: {
        ...mapActions({
            terminate: 'call/terminate',
            answer: 'call/answer',
            updateCall: 'call/updateCall',
            closeWindow: 'call/closeWindow',
        }),
        attachMedia: function () {
            if (!this.session) {
                return;
            }

            //когда я звоню
            if (this.requestType === 'outcoming') {

                // this.session.connection.addEventListener('addstream', (e) => {
                //     this.$refs.remoteVideo.srcObject = e.stream;
                // });

                this.session.connection.addEventListener('track', e => {
                    this.$refs.remoteVideo.srcObject = e.streams[0];
                }, false);

            } else {
                //когда нам звонят
                this.session.on('peerconnection', (data) => {

                    // data.peerconnection.addEventListener('addstream', (e) => {
                    //     this.$refs.remoteVideo.srcObject = e.stream;
                    // });

                    data.peerconnection.addEventListener('track', e => {
                        this.$refs.remoteVideo.srcObject = e.streams[0];
                    }, false);
                });
            }
        },
        toggleCamera: function () {
            this.isEnabledCamera = !this.isEnabledCamera;
            this.isEnabledScreen = false;
        },
        toggleMic: function () {
            this.isEnabledMic = !this.isEnabledMic;
        },
        async toggleScreen() {
            this.isEnabledScreen = !this.isEnabledScreen;
            this.isEnabledCamera = false;
        },
        stopStream: function () {
            const stream = this.$refs.remoteVideo?.srcObject;
            const tracks = stream ? stream.getTracks() : null;
            tracks ? tracks.forEach((track) => {
                track.stop();
            }) : null;
            this.$refs.remoteVideo.srcObject = null;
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
        session() {
            this.attachMedia();
        },
        isEnabledCamera() {
            if (this.isEnabledCamera) {
                navigator.mediaDevices.getUserMedia({audio: true, video: true})
                    .then((stream) => {
                        this.$refs.selfView ? (this.$refs.selfView.srcObject = stream) : null;
                    });
            } else {
                this.$refs.selfView ? (this.$refs.selfView.srcObject = null) : null;
            }

            JsSIPService.mute(this.session, {video: true});
        },
        isEnabledMic() {
            JsSIPService.mute(this.session, {audio: true});
        },
        isEnabledScreen() {
            if (this.isEnabledScreen) {
                try {
                    navigator.mediaDevices.getDisplayMedia({
                        video: {
                            cursor: "always",
                            mediaSource: "screen",
                        },
                        audio: false
                    })
                        .then((streams) => {
                            this.$refs.selfView ? (this.$refs.selfView.srcObject = streams) : null;

                            const videoTrack = streams.getVideoTracks()[0];
                            if (!this.session.connection) {
                                return;
                            }
                            const sender = this.session.connection.getSenders().find((stream) => {
                                return stream.track.kind === videoTrack.kind;
                            });

                            sender.replaceTrack(videoTrack);
                        }, function (error) {
                            console.log("error ", error);
                        });
                } catch (ex) {
                    console.log("Error occurred", ex);
                }

            } else {
                // let tracks = videoElem.srcObject.getTracks();
                //
                // tracks.forEach(track => track.stop());
                // videoElem.srcObject = null;

                const options = {video: true, audio: true};
                navigator.mediaDevices.getUserMedia(options)
                    .then((streams) => {
                        const videoTrack = streams.getVideoTracks()[0];
                        if (!this.session.connection) {
                            return;
                        }
                        const sender = this.session.connection.getSenders().find(function (stream) {
                            return stream.track?.kind === videoTrack.kind;
                        });
                        sender.replaceTrack(videoTrack);
                    }, function (error) {
                        console.log("error ", error);
                    });

                this.$refs.selfView ? (this.$refs.selfView.srcObject = null) : null;
            }
        },

        step() {
            switch (this.step) {
                case 'progress':
                    console.log('progress');

                    Object.assign(this.$data, initialState());

                    this.ringTimer = setInterval(() => {
                        this.ringTime++;
                    }, 1000);
                    this.updateCall({status: 3}); // to const ring - 3
                    break;
                case 'user confirmed':
                    console.log('user confirmed');
                    break;
                case 'client confirmed': //Case only call out
                    console.log('client confirmed');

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
};
</script>

<style scoped>
</style>
