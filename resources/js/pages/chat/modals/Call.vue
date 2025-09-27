<template>
    <div class="call-modal" :class="[modalData.room.code.indexOf('personal_') === 0 ? '' : 'call-group',fullscreen ? 'extended-modal' : 'modal'].join(' ')">
<!--        <janus-videoroom :janus-url="modalData.janusUrl" ref="videoroom" :room-name="modalData.room.code"/>-->
        <div class="call-modal__top">
            <div class="call-modal__top-button-list">
                <button class="btn__not-bg tooltipe-hover" @click="hideCall"><i class="icon-square"></i><span class="tooltipe">Свернуть</span></button>
                <button class="btn__not-bg open-all-window tooltipe-hover" @click="fullscreen = !fullscreen"><i class="icon-focus"></i> <span class="tooltipe">{{ fullscreen ? 'Свернуть в окно' : 'Развернуть на весь экран' }}</span></button>
            </div>
        </div>
        <div class="call-modal__content call-modal__content__tet" v-if="modalData.room.code.indexOf('personal_') === 0">
            <div class="call-modal__content__user-1" v-for="trackId in remoteTracksList" :key="trackId">
                <video :id="'remotevideo' + trackId" height="277" width="548" autoplay playsinline/>
                <!--<div class="call-modal__content__user-name">Анастасия Павлова</div>-->
            </div>
            <div class="call-modal__content__user-2" v-for="trackId in localTracksList" :key="trackId">
                <video height="88" :id="'myvideo' + trackId" autoplay playsinline muted="muted" :style="camMute ? 'display: none;' : ''"/>
            </div>

        </div>
        <div class="call-modal__content" v-else>
            <div class="user-call-area">
                <div class="user-call-area__item" v-for="trackId in localTracksList" :key="trackId">
                    <div class="user-info-block" v-if="onlyAudio">
                        <audio :id="'myvideo' + trackId" width=100% autoplay playsinline muted="muted"/>
                        <div class="user-info-block__avatar__img" style="/*background-image: url('img/user.jpeg')*/"></div>
                        <div class="user-info-block__name">Вы</div>
                    </div>
                    <video v-else :id="'myvideo' + trackId" width=100% autoplay playsinline muted="muted" :style="camMute ? 'display: none;' : ''"/>
                    <div class="user-info-block" v-if="camMute">
                        <div class="user-info-block__avatar__img"><div class="chat_cart__avatar__img yellow">{{ $helpers.firstChar(modalData.title) }}</div></div>
                        <div class="user-info-block__name">Вы</div>
                    </div>
                </div>
                <div class="user-call-area__item" v-for="trackId in remoteTracksList" :key="trackId">
                    <div class="user-info-block" v-if="onlyAudio">
                        <audio :id="'remotevideo' + trackId" width=100% autoplay playsinline muted="muted"/>
                        <div class="user-info-block__avatar__img" style="/*background-image: url('img/user.jpeg')*/"></div>
                        <div class="user-info-block__name">Анастасия Павлова</div>
                    </div>
                    <video v-else :id="'remotevideo' + trackId" width=100% autoplay playsinline/>
                </div>
                <!--<div class="user-call-area__item">
                    <div class="user-info-block">
                        <div class="user-info-block__avatar__img" style="background-image: url('img/user.jpeg')"></div>
                        <div class="user-info-block__name">Анастасия Павлова</div>
                    </div>
                </div>
                <div class="user-call-area__item">
                    <img src="img/user_call1.jpeg" alt="office.jpeg">
                </div>
                <div class="user-call-area__item user-call-area__item__talk ">
                    <img src="img/user_call.jpg" alt="office.jpeg">
                </div>-->
            </div>
            <!--<div class="user-info-block">
                <div class="user-info-block__avatar__img" style="/*background-image: url('img/user.jpeg')*/"><div class="chat_cart__avatar__img yellow">{{ $helpers.firstChar(modalData.title) }}</div></div>
                <div class="user-info-block__name">{{ modalData.title }}</div>
                <div class="user-info-block__status">Звонок...</div>
            </div>-->
        </div>
        <div class="call-modal__bottom">
            <div class="call-modal__bottom-button-list">
                <!--<button class="btn__not-bg btn__action tooltipe-hover" data-tooltipe="Выключить трансляцию"><i class="icon-desktop"></i><span class="tooltipe">Транслировать экран</span></button>-->
                <button class="btn__not-bg btn__action tooltipe-hover" :class="camMute ? 'btn__not-bg__active' : ''" @click="camMute = !camMute"><i class="icon-video"></i><span class="tooltipe">{{ camMute ? 'Включить камеру' : 'Выключить камеру' }}</span></button>
                <button class="btn__not-bg btn__action tooltipe-hover" :class="micMute ? 'btn__not-bg__active' : ''" @click="micMute = !micMute"><i class="icon-microphone"></i><span class="tooltipe">{{ micMute ? 'Включить звук' : 'Выключить звук' }}</span></button>
                <button class="btn__not-bg call-close" v-if="modalData.join" @click="leave"><i class="icon-phone-times"></i></button>
                <button class="btn__not-bg call-in" v-else @click="join"><i class="icon-phone"></i></button>
            </div>
        </div>
    </div>
</template>

<script>
import { mapGetters, mapState, mapActions } from 'vuex'
export default {
    props: ['modalData'],
    data: () => ({
        success: false,
        datasend: '',
        fullscreen: false,
        micMute: false,
        camMute: false,
    }),
    mounted() {
        if (this.modalData?.join) {
            this.join();
        }
    },
    components: {
        // 'janus-videoroom': require('@/components/janus/JanusVideoroom.vue').default,
    },
    methods: {
        join() {
            let that = this;
            // let checkConnect = setInterval(() => {
            //     if (that.$refs.videoroom.handle) {
            //         that.$refs.videoroom.vrRegister();
            //         clearInterval(checkConnect);
            //     }
            // }, 500);
        },
        leave() {
            bus.$emit('hide-modal');
            this.$refs.videoroom.vrLeave();
        },
        hideCall() {
            bus.$emit('hide-call');
        },
    },
    computed: {
        ...mapGetters('videoroom', {
            localTracksList: 'localTracksList',
            remoteTracksList: 'remoteTracksList',
            onlyAudio: 'onlyAudio',
        }),
    },
    watch: {
        micMute(mute) {
            this.$refs.videoroom.vrAudioMute(mute);
            bus.$emit('update-notify', {
                type: 'call_mic',
                model_type: 'chat',
                model_id: this.modalData.room.id,
                value: mute ? 'mute' : 'unmute',
                value_num: mute ? 0 : 1,
            });
        },
        camMute(mute) {
            this.$refs.videoroom.vrVideoMute(mute);
            bus.$emit('update-notify', {
                type: 'call_cam',
                model_type: 'chat',
                model_id: this.modalData.room.id,
                value: mute ? 'mute' : 'unmute',
                value_num: mute ? 0 : 1,
            });
        },
    },
};
</script>
