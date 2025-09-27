<template>
    <div class="call-modal call-modal__write-video">
        <div class="call-modal__top">
            <div class="call-modal__top-time">{{ currentTime }}</div>
            <div class="call-modal__top-button-list">
                <button class="btn__not-bg close-write-video tooltipe-hover" v-if="!recording" @click="close()"><i class="icon-times"></i><span class="tooltipe">Закрыть</span></button>
            </div>
        </div>
        <div class="call-modal__content call-modal__content__tet">
            <div class="call-modal__content__user-1">
                <video :ref="ref" class="block-img" autoplay muted></video>
            </div>
        </div>
        <div class="call-modal__bottom">
            <div class="call-modal__bottom-button-list">
                <button class="btn-start-write-video" v-if="!recording" @click="record"><i class="icon-play-video"></i><span class="text-btn">Начать запись</span></button>
                <button class="btn__action btn-stop-write-video" v-if="recording" @click="stop"><i class="icon-stop-video"></i><span class="text-btn">Завершить</span></button>
            </div>
        </div>
    </div>
    <!-- <div class="call-modal" :class="{modal: !fullscreen, 'extended-modal': fullscreen}">
        <div class="call-modal__top">
            <div class="call-modal__top-button-list">
                <button class="btn__not-bg open-all-window tooltipe-hover" @click="fullscreen = !fullscreen"><i :class="{'icon-focus': !fullscreen, 'icon-compress': fullscreen}"></i> <span class="tooltipe">{{ fullscreen ? 'Свернуть в окно' : 'Развернуть на весь экран' }}</span></button>
                <button class="btn__not-bg tooltipe-hover" v-if="!recording" @click="close()"><i class="icon-times"></i><span class="tooltipe">Закрыть</span></button>
            </div>
        </div>
        <div class="call-modal__content call-modal__content__tet">

            <div class="call-modal__content__user-1">
                <video id="webcam" height="277" width="548" autoplay muted></video>
            </div>
        </div>
        <div class="call-modal__bottom">
            <div class="call-modal__bottom-button-list">
                <button class="btn__not-bg btn__action" v-if="!recording" :class="{'btn__not-bg__active': recording}" @click="record"><i class="material-icons">radio_button_checked</i></button>
                <button class="btn__not-bg call-close" v-if="recording" @click="stop()"><i class="material-icons">stop</i></button>
            </div>
        </div>
    </div> -->
</template>

<script>
import RecordMessage from '../components/RecordMessage.js';
export default {
    props: ['modalData'],
    mixins: [RecordMessage],
    created() {
        this.onlyAudio = this.modalData.onlyAudio;
    },
    mounted() {
        this.$on('onRecordMessage', file => {
            bus.$emit('onRecordMessage', file);
            this.close();
        });
    },
    methods: {
        close() {
            bus.$emit('hide-modal');
        },
    },
};
</script>