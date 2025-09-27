<template>
    <div class="call-modal__content ">
        <div class="user-call-area-scroll">
            <div class="user-call-area-grid" :class="greedClass">
                <div class="user-call-area__item">
                    <video ref="selfView" :srcObject.prop="streamLocal" class="block-img" autoplay muted="muted" v-if="streamLocal" />
                    <div class="user-info-block" v-else>
                        <div class="user-info-block__avatar__img" style="background-image: url('img/user.jpeg')"></div>
                        <div class="user-info-block__name">Вы</div>
                    </div>
                    <div class="user-info-block">
                        <div class="user-info-block__name">Вы</div>
                    </div>
                </div>
                <div class="user-call-area__item" v-for="(stream, key) in streamRemote" :key="stream.id" v-if="stream.active">
                    <video :ref="`remoteVideo-${key}`" class="block-img" :srcObject.prop="stream" autoplay v-if="true" />
                    <div class="user-info-block" v-else>
                        <div class="user-info-block__avatar__img" style="background-image: url('img/user.jpeg')"></div>
                        <div class="user-info-block__name">{{ callers[stream.label].name }}</div>
                    </div>
                    <div class="user-info-block">
                        <div class="user-info-block__name">{{ callers[stream.label].name }}</div>
                    </div>
                </div>
            </div>
        </div>
        <!-- <div class="call-modal-user-list">
            <div class="info-group-button">
                <div class="info-group__count"><i class="icon-users-alt"></i> <span class="name-group">Курилка</span> 3 участника</div>
                <button class="btn__not-bg"><i class="icon-ellipsis-v"></i></button>
            </div>

            <div class="chat-list">

                <div class="chat_cart chat_cart__no-read">
                    <div class="chat_cart__avatar">
                        <div class="chat_cart__avatar__img" style="background-image: url('img/user.jpeg')"></div>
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
                        <div class="chat_cart__avatar__img" style="background-image: url('img/user_call1.jpeg')"></div>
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
                        <div class="chat_cart__avatar__img" style="background-image: url('img/user_call.jpeg')"></div>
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
        </div> -->
    </div>
</template>

<script>
import {mapActions, mapGetters} from 'vuex';
import JsSIPService from "@/services/JsSIP.service";

export default {
    components: {},
    props: {
        isEnabledCamera: Boolean,
        isEnabledScreen: Boolean,
        isEnabledMic: Boolean,
    },
    data: () => ({
        streamRemotelength: 0,
        greedClass: {'user-call-area-grid__1': true},
    }),
    computed: {
        ...mapGetters({
            calling: 'call/calling',
            ring: 'call/ring',
            requestType: 'call/requestType',
            callerUser: 'call/callerUser',
            session: 'call/session',
            streamLocal: 'call/streamLocal',
            streamRemote: 'call/streamRemote',
            callers: 'call/callers',
        }),
    },
    methods: {
        // attachMedia: function () {
        //     if (!this.session) {
        //         return;
        //     }

        //     //когда я звоню
        //     if (this.requestType === 'outcoming') {
        //         this.session.connection.addEventListener('track', e => {
        //             this.$refs.remoteVideo ? this.$refs.remoteVideo.srcObject = e.streams[0] : null;
        //         }, false);

        //     } else {
        //         //когда нам звонят
        //         this.session.on('peerconnection', (data) => {
        //             data.peerconnection.addEventListener('track', e => {
        //                 // this.$refs.remoteVideo.srcObject = e.streams[0];
        //                 this.$refs.remoteVideo ? this.$refs.remoteVideo.srcObject = e.streams[0] : null;
        //             }, false);
        //         });
        //     }
        // },
    },
    watch: {
        streamRemote() {
            console.log('!!!streamRemote', this.streamRemote)
            this.streamRemotelength = this.streamRemote.filter(s => s.active).length;
            let customSizes = [1, 2, 3, 4, 5, 6, 7, 9, 17],
                customClass = {};
            customClass['user-call-area-grid__' + (this.streamRemotelength + 1)] = true;
            this.greedClass = customSizes.includes(this.streamRemotelength + 1) ? customClass : {};
        },
        session() {
            //this.attachMedia();
        },
        isEnabledCamera() {
            /*if (this.isEnabledCamera) {
                navigator.mediaDevices.getUserMedia({audio: true, video: true})
                    .then((stream) => {
                        this.$refs.selfView ? (this.$refs.selfView.srcObject = stream) : null;
                    });
            } else {
                this.$refs.selfView ? (this.$refs.selfView.srcObject = null) : null;
            }*/

            //JsSIPService.mute(this.session, {video: true});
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
                            if (!this.session.connection) {
                                return;
                            }
                            const videoTrack = streams.getVideoTracks()[0];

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
                const options = {video: true, audio: true};
                navigator.mediaDevices.getUserMedia(options)
                    .then((streams) => {
                        if (!this.session.connection) {
                            return;
                        }
                        const videoTrack = streams.getVideoTracks()[0];

                        const sender = this.session.connection.getSenders().find(function (stream) {
                            return stream.track?.kind === videoTrack.kind;
                        });
                        sender.replaceTrack(videoTrack);
                    }, function (error) {
                        console.log("error ", error);
                    });

                this.$refs.selfView ? (this.$refs.selfView.srcObject = null) : null;

                // JsSIPService.mute(this.session, {video: true});
            }
        },
    }
};
</script>

<style>
.menu {
    z-index: 200 !important;
}
.call-modal__content .user-call-area__item .user-info-block {
  position: absolute;
  display: none;
}
.call-modal__content .user-call-area__item:hover .user-info-block {
  display: unset;
}
</style>
