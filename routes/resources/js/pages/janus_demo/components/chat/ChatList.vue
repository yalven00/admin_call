<template>
    <div>
        <a class="d-flex" href="#">добавить чат с клиентом</a>
        <a class="d-flex" href="#">добавить чат с партнёром</a>
        <div class="h4 py-6">Чат с коллегами по обращению #4534</div>
        <v-sheet
            border
            height="auto"
            min-height="100"
            outlined
            width="100%"
        >
            <v-tabs v-model="chat">
                <v-tab v-for="roomName in roomList" :key="roomName" style="width: 50%;">{{ roomNameList[roomName] }}</v-tab>
            </v-tabs>
            <v-tabs-items v-model="chat" class="pt-6">
                <v-tab-item v-for="roomName in roomList" :key="roomName">
                    <chat-item :janus-url="janusUrl" :chat-name="roomName" />
                </v-tab-item>
            </v-tabs-items>
        </v-sheet>
    </div>
</template>

<script>
export default {
    props: ['janusUrl'],
    data: () => ({
        chat: null,
        roomList: ['sale', 'it'],
        roomNameList: {
            sale: 'Отдел продаж',
            it: 'Отдел IT',
        },
    }),
    mounted() {
    },
    components: {
        'chat-item': require('./ChatItem.vue').default,
    },
    computed: {
    },
    methods: {
    },
}
</script>
