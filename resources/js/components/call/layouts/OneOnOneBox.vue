<template>
    <div class="call-modal__content">
        <div v-if="this.ring" class="user-info-block">
            <div class="user-info-block__avatar__img" style="background-image: url('/img/user.jpeg')">
            </div>
            <div class="user-info-block__name">{{ callerUser.name_surname }}</div>
            <div class="user-info-block__status">Звонок...</div>
        </div>

        <div v-show="this.calling" class="call-modal__content__user-1">
            <!--                <img v-if="this.$refs.remoteVideo" src="/img/modal.jpeg" alt="user1" class="block-img">-->
            <video ref="remoteVideo" class="block-img" autoplay></video>
            <div class="call-modal__content__user-name">{{ callerUser.name_surname }}</div>
        </div>

        <div v-show="this.calling" class="call-modal__content__user-2">
            <video class="block-img" v-if="this.isEnabledCamera || this.isEnabledScreen" ref="selfView" autoplay
                   muted="muted"/>
            <img v-else src="/img/modal1.jpeg" alt="user1" class="block-img">
        </div>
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
    data() {
        return {};
    },
    computed: {
        ...mapGetters({
            calling: 'call/calling',
            ring: 'call/ring',
            requestType: 'call/requestType',
            callerUser: 'call/callerUser',
            session: 'call/session',
        }),
    },
    methods: {
        attachMedia: function () {
            if (!this.session) {
                return;
            }

            //когда я звоню
            if (this.requestType === 'outcoming') {
                this.session.connection.addEventListener('track', e => {
                    this.$refs.remoteVideo ? this.$refs.remoteVideo.srcObject = e.streams[0] : null;
                }, false);

            } else {
                //когда нам звонят
                this.session.on('peerconnection', (data) => {
                    data.peerconnection.addEventListener('track', e => {
                        // this.$refs.remoteVideo.srcObject = e.streams[0];
                        this.$refs.remoteVideo ? this.$refs.remoteVideo.srcObject = e.streams[0] : null;
                    }, false);
                });
            }
        },
    },
    watch: {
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

<style scoped>
</style>
