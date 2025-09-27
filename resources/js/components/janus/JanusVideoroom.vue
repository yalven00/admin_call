<template>
    <div>
        <janus-init :janus-url="janusUrl"/>
    </div>
</template>

<script>
import Videoroom from './Videoroom.js';
import { mapGetters, mapState, mapActions } from 'vuex'
export default {
    props: ['janusUrl', 'roomName'],
    mixins: [Videoroom],
    components: {
        'janus-init': require('@/components/janus/JanusInit.vue').default,
    },
    data: () => ({
    }),
    mounted() {
        if (this.status == 4) {
            this.vrAttachPlugin()
        }
    },
    methods: {
        ...mapActions('janus', [
            'setStatusName',
        ]),
        ...mapActions('janus', [
            'setError',
        ]),
    },
    computed: {
        ...mapGetters('janus', {
            connect: 'connect',
            error: 'error',
            status: 'status',
            statusName: 'statusName',
        }),
    },
    watch: {
        status(s) {
            if (s == 4) {
                this.vrAttachPlugin()
            }
        },
    },
}
</script>
