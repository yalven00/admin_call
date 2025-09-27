<template>
    <div class="chat_cart__galery-item chat_cart__galery-item__video">
        <a target="_blank" :href="'#mssaege-video-' + _uid" data-fancybox="add-message__galery">
            <!-- <img v-if="preview" :src="preview" :alt="file.title"> -->
            <canvas :ref="previewRef"></canvas>
        </a>
        <span v-if="!hideRemove" class="chat_cart__galery-item__close childe-hover" @click="$emit('fileAction', {action: 'fileUncheck', data: file})"><i class="icon-times"></i></span>
        <span class="chat_cart__galery-item__video-time"><i :class="{'icon-play-video': !played, 'icon-pause-video': played}"></i>{{ duration }}</span>
        <div class="chat-video-area gallery_video" :id="'mssaege-video-' + _uid">
            <video class="chat-video-tag" controls :src="file.src" :type="file.type" :ref="ref">
                Your browser does not support the video element.
            </video>

            <div class="chat-video__controls" v-if="false">
                <button class="btn__not-bg chat-video__btn-play" @click="play"><i class="icon-play-video"></i></button>

                <div class="chat-player__play-time-area">
                    <div class="chat-player__play-time">{{ currentTime }}</div>\
                    <div class="chat-player__play-time-all">{{ duration }}</div>
                </div>
                <div class="chat-range-block">
                    <input class="chat-video__time-range" type="range" value="0" min="0" max="10" step="0">
                </div>
                <button class="btn__not-bg chat-video__btn-volume"><i class="icon-no-sound"></i></button>
                <div class="chat-range-block">
                    <input class="chat-video__volume-range" value="0" type="range" min="0" max="10" step="0">
                </div>
                <button class="btn__not-bg chat-video__btn-expand"><i class="icon-expand"></i></button>
                <div class="btn__not-bg btn-active-menu"><i class="icon-ellipsis-v"></i>
                    <ul class="chat_cart__active_menu">
                        <li class="chat_cart__active_menu__item">Переслать</li>
                        <li class="chat_cart__active_menu__item">Сохранить как...</li>
                        <li class="chat_cart__active_menu__item remove">Удалить</li>
                    </ul>
                </div>
            </div>
        </div>
    </div>
</template>

<script>
import Playable from './Playable.js';
export default {
    props: ['file', 'hide-remove'],
    data: () => ({
    }),
    mixins: [Playable],
    methods: {
        
    },
}
</script>

<style scoped>
.chat-player__play-btn {
    color: #fff !important;
}
.chat_cart__galery canvas {
  width: 100%;
  height: 100%;
  object-fit: cover;
  object-position: center center;
  margin: auto;
  border-radius: 5px;
}
</style>