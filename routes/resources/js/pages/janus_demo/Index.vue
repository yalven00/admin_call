<template>
    <div>
        <v-row class="pa-6">
            <v-col md="9">
                <v-row class="py-6">
                    <v-col md="12">
                        <calls :janus-url="janusUrl"  />
                    </v-col>
                    <v-col md="12">
                        <videoroom :janus-url="janusUrl" />
                    </v-col>
                    <v-col md="12">
                        <recordplay :janus-url="janusUrl" />
                    </v-col>
                </v-row>
            </v-col>
            <v-col md="3">
                <chat-list :janus-url="janusUrl" />
            </v-col>
        </v-row>
    </div>
</template>

<script>
export default {
    data: () => ({
        janusUrl: ['wss://112-24.ru:8989', '/janus'],
    }),
    mounted() {
    },
    components: {
        'calls': require('./components/Calls.vue').default,
        'chat-list': require('./components/chat/ChatList.vue').default,
        'videoroom': require('./components/Videoroom.vue').default,
        'recordplay': require('./components/Recordplay.vue').default,
    },
}
</script>