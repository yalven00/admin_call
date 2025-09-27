<template>
    <v-list style="height: 726px" class="overflow-y-auto">
        <v-list-item :style="(msg.name || msg.from) == username ? 'width: 78.5%; margin-left: 21.5%;' : 'width: 78.5%;'" v-for="( msg, km ) in items" :key="km">
            <v-list-item-content>
                <v-list-item-title :class="(msg.name || msg.from) == username ? 'd-flex justify-end' : ''">[{{ msg.datetime || getMessageTime(msg.created_at) }}]&nbsp;<b v-html="(msg.name || msg.from) == username ? 'Вы' : (msg.name || msg.from)" :style="'color:' + msg.color"></b></v-list-item-title>
                <v-list-item-subtitle v-if="msg.message" style="white-space: normal; border: 1px solid;" class="rounded pa-2 grey--text" v-html="msg.message"></v-list-item-subtitle>
            </v-list-item-content>
        </v-list-item>
    </v-list>
</template>

<script>
    import calls from '@/api/calls'
    export default {
        extends: require('@/components/abstract/List.vue').default,
        props: ['roomName', 'msgs', 'username'],
        data() {
            return {
                path: "/chat/list",
                messages: {
                    createSuccess: "Сообщение отправлено",
                },
                dialog: false,
            }
        },
        mounted() {
        },
        watch: {
            /*roomName() {
                this.loadItems();
            },*/
            msgs(messages) {
                if (messages != undefined) {
                    this.items.push(messages[messages.length - 1]);
                }
            },
        },
        computed: {
            urlParams() {
                return {code: this.roomName, room: this.roomId};
            }
        },
        components: {
            //'category-form': require('./CategoryForm.vue').default,
        },
        methods: {
            getMessageTime(json) {
                return calls.getMessageTime(json)
            },
        },
    }
</script>
