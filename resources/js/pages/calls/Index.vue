<template>
    <div>
        <!--<v-row>
            <v-col md="2" class="d-flex justify-start align-center">
                <v-img src="/img/logo2.png" height="126px" width="126px" contain stile="border-radius: 10px;"></v-img>
                <v-icon size="65">mdi-headset</v-icon>
            </v-col>
            <v-col md="8" class="d-flex justify-center align-center">
                <div class="text-h2" v-if="incomingCallsList[0]">Звонит: {{ incomingUsers[incomingCallsList[0]] ? incomingUsers[incomingCallsList[0]].name : incomingCallsList[0] }}</div>
                <div class="text-h2" v-else-if="callPhone && handset == 'red'">Исходящий: {{ callPhone }}</div>
                <div class="text-h2" v-else>Линия свободна</div>
            </v-col>
            <v-col md="2" class="d-flex justify-end">
                <v-row>
                    <v-col md="12" class="d-flex justify-center align-end text-subtitle-1"><v-icon class="mr-3">mdi-account-circle-outline</v-icon> Иванов Иван</v-col>
                    <v-col md="6" class="d-flex justify-end align-start"><v-icon>mdi-headset</v-icon>120</v-col>
                    <v-col md="6" class="d-flex justify-start align-start"><v-icon>mdi-star-outline</v-icon>3,9</v-col>
                </v-row>
            </v-col>
        </v-row>
        <hr>-->
        <calls />
        <static1 />
        <v-row class="pa-6">
            <v-col md="9">
                <static2 />
            </v-col>
            <v-col md="3">
                <chats-list />
            </v-col>
        </v-row>
        <static3 />
    </div>
</template>

<script>
export default {
    data: () => ({
    }),
    mounted() {
    },
    components: {
        'calls': require('./components/Calls.vue').default,
        'chats-list': require('./components/ChatList.vue').default,
        'static1': require('./components/Static1.vue').default,
        'static2': require('./components/Static2.vue').default,
        'static3': require('./components/Static3.vue').default,
    },
}
</script>