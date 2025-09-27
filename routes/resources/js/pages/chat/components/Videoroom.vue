<template>
    <div>
        <janus-videoroom :janus-url="janusUrl" ref="videoroom"/>
        <button @click="arRegister"><v-icon>headset_mic</v-icon> аудиочат</button>
        <button @click="vrRegister"><v-icon>videocam</v-icon> видеочат</button>
        <button @click="vrLeave"><v-icon>videocam</v-icon> отключиться</button>
        <v-container class="grey lighten-5">
            <v-row no-gutters>
                <v-col v-for="trackId in localTracksList" :key="trackId" cols="12" sm="4">
                    <audio v-if="onlyAudio" :id="'myvideo' + trackId" width=100% autoplay playsinline muted="muted"/>
                    <video v-else :id="'myvideo' + trackId" width=100% autoplay playsinline muted="muted"/>
                </v-col>
                <v-col v-for="trackId in remoteTracksList" :key="trackId" cols="12" sm="4">
                    <audio v-if="onlyAudio" :id="'remotevideo' + trackId" width=100% autoplay playsinline/>
                    <video v-else :id="'remotevideo' + trackId" width=100% autoplay playsinline/>
                </v-col>
            </v-row>
        </v-container>
    </div>
</template>

<script>
import { mapGetters, mapState, mapActions } from 'vuex'
export default {
    props: ['janusUrl'],
    data: () => ({
    }),
    mounted() {
    },
    components: {
        'janus-videoroom': require('@/components/janus/JanusVideoroom.vue').default,
    },
    computed: {
        ...mapGetters('videoroom', {
            localTracksList: 'localTracksList',
            remoteTracksList: 'remoteTracksList',
            onlyAudio: 'onlyAudio',
        }),
    },
    methods: {
        arRegister() {
            this.$refs.videoroom.arRegister();
        },
        vrRegister() {
            this.$refs.videoroom.vrRegister();
        },
        vrLeave() {
            this.$refs.videoroom.vrLeave();
        },
    },
}
</script>