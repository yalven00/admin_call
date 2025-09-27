<template>
    <audio ref="player" autoplay  :srcObject.prop="streamAudio" />
</template>

<script>
import {mapActions, mapGetters} from 'vuex'

export default {
    name: "incoming-box",
    computed: {
        ...mapGetters({
            ring: 'call/ring',
            requestType: 'call/requestType',
            volume: 'call/volume',
            streamAudio: 'call/streamAudio',
        }),
    },
    watch: {
        /*streamAudio(stream) {
            this.$refs.player.srcObject = stream;
        },*/
        /*ring() {
            if (this.ring === true && this.requestType === "incoming") {
                //Play music
                const playPromise = this.$refs.player.play()

                if (playPromise !== undefined) {
                    playPromise.then(function() {
                        // Automatic playback started!
                    }).catch(function(error) {
                        // Automatic playback failed.
                        // Show a UI element to let the user manually start playback.
                    })
                }

            //Case client terminated
            } else {
                this.$refs.player.load()
            }
        },*/
    }
}
</script>

<style>
</style>
