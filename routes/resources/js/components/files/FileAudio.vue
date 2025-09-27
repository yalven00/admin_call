<template>
    <div class="chat-player-area">
        <audio class="chat-audio-tag" controls :src="file.src" :type="file.type" :ref="ref">
            Your browser does not support the audio element.
        </audio>
        <div class="chat-player">
            <button class="chat-player__play-btn" @click="play"><i :class="{'icon-play-video': !played, 'icon-pause-video': played}"></i></button>
            <div class="range-area">
                <av-waveform
                    :ref-link="ref"
                    :canv-width="154"
                    :canv-height="31"
                    :playtime="false"
                ></av-waveform>
            </div>
            <div class="chat-player__play-time-area">
                <div class="chat-player__play-time">{{ currentTime }}</div>\
                <div class="chat-player__play-time-all">{{ duration }}</div>
            </div>
            <div v-if="!hideRemove" class="remove-audio btn__not-bg" @click="$emit('fileAction', {action: 'fileUncheck', data: file})"><i class="icon-times"></i></div>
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
</style>