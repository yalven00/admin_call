<template>
    <div>
        <!--<div v-if="status">Janus status: {{ statusName }}</div>
        <div v-if="error">{{ error }}</div>-->
    </div>
</template>

<script>
import { Janus } from 'janus-gateway';
import { mapGetters, mapState, mapActions } from 'vuex'
export default {
    props: ['janusUrl'],
    data: () => ({
    }),
    mounted() {
        if (this.status === 0) {
            this.setStatus(1)
            Janus.init({
                debug: "all",
                /*iceServers: [
                    {url:'stun:stun01.sipphone.com'},
                    {url:'stun:stun.ekiga.net'},
                    {url:'stun:stun.fwdnet.net'},
                    {url:'stun:stun.ideasip.com'},
                    {url:'stun:stun.iptel.org'},
                    {url:'stun:stun.rixtelecom.se'},
                    {url:'stun:stun.schlund.de'},
                    {url:'stun:stun.l.google.com:19302'},
                    {url:'stun:stun1.l.google.com:19302'},
                    {url:'stun:stun2.l.google.com:19302'},
                    {url:'stun:stun3.l.google.com:19302'},
                    {url:'stun:stun4.l.google.com:19302'},
                    {url:'stun:stunserver.org'},
                    {url:'stun:stun.softjoys.com'},
                    {url:'stun:stun.voiparound.com'},
                    {url:'stun:stun.voipbuster.com'},
                    {url:'stun:stun.voipstunt.com'},
                    {url:'stun:stun.voxgratia.org'},
                    {url:'stun:stun.xten.com'},
                    {
                        url: 'turn:numb.viagenie.ca',
                        credential: 'muazkh',
                        username: 'webrtc@live.com'
                    },
                    {
                        url: 'turn:192.158.29.39:3478?transport=udp',
                        credential: 'JZEOEt2V3Qb0y27GRntt2u2PAYA=',
                        username: '28224511:1379330808'
                    },
                    {
                        url: 'turn:192.158.29.39:3478?transport=tcp',
                        credential: 'JZEOEt2V3Qb0y27GRntt2u2PAYA=',
                        username: '28224511:1379330808'
                    }
                ],*/
                dependencies: Janus.useDefaultDependencies(),
                callback: () => {
                    this.setStatus(2)
                    this.jconnect(this.janusUrl)
                }
            })
        }
    },
    methods: {
        ...mapActions('janus', [
            'setConnect',
        ]),
        ...mapActions('janus', [
            'setStatus',
        ]),
        ...mapActions('janus', [
            'setError',
        ]),
        jconnect(server) {
            this.setStatus(3)
            let janus = new Janus({
                server,
                success: () => {
                    /*this.sipAttachPlugin()
                    this.vrAttachPlugin()
                    this.trAttachPlugin()*/
                    this.setStatus(4)
                },
                error: (error) => {
                    this.setStatus(0)
                    this.onError('Failed to connect to janus server', error)
                },
                destroyed: () => {
                    this.setStatus(0)
                }
            })
            this.setConnect(janus)
        },
        onError(message, error='') {
            Janus.error(message, error)
            this.setError(message + error)
        },
        onStatus(message, error='') {
            this.status = message + error
        },
    },
    computed: {
        /*...mapState({
            statusName: state => state.janus.statusName
        }),*/
        ...mapGetters('janus', {
            connect: 'connect',
            error: 'error',
            status: 'status',
            statusName: 'statusName',
        }),
    },
    watch: {
    },
}
</script>
