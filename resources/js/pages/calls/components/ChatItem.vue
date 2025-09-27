<template>
    <div>
        <janus-textroom 
            :janus-url="['wss://112-24.ru:8989', '/janus']" 
            :room-name="chatName" 
            ref="textroom"
            @newMessage="addNewMessage"
        />

        <v-list style="height: 726px" class="overflow-y-auto" :id="'chatroom_' + chatName">
            <v-list-item :style="(msg.name || msg.from) == user.name ? 'width: 78.5%; margin-left: 21.5%;' : 'width: 78.5%;'" v-for="( msg, km ) in messageList" :key="km">
                <v-list-item-content>
                    <v-list-item-title :class="(msg.name || msg.from) == user.name ? 'd-flex justify-end' : ''">[{{ msg.datetime || $helpers.parseTime(msg.created_at) }}]&nbsp;<b v-html="(msg.name || msg.from) == user.name ? 'Вы' : (msg.name || msg.from)" :style="'color:' + msg.color"></b></v-list-item-title>
                    <v-list-item-subtitle v-if="msg.message" style="white-space: normal; border: 1px solid;" class="rounded pa-2 grey--text" v-html="msg.message"></v-list-item-subtitle>
                </v-list-item-content>
            </v-list-item>
        </v-list>
        <hr>
        <v-text-field v-model="datasend" v-on:keyup.enter="trSendMsg">
            <v-icon slot="prepend">attach_file</v-icon>
            <v-icon slot="append" class="mx-2">cloud</v-icon>
            <v-icon slot="append" class="mx-2">videocam</v-icon>
            <v-icon slot="append" class="mx-2" @click="trSendMsg">send</v-icon>
        </v-text-field>
    </div>
</template>

<script>
import { mapGetters, mapState, mapActions } from 'vuex'
export default {
    props: ['chatName'],
    extends: require('@/components/abstract/List.vue').default,
    data: () => ({
        path: "/chat/list?sortBy[]=created_at&sortDesc[]=true",
        messages: {
            createSuccess: "Сообщение отправлено",
        },
        dialog: false,

        chatId: 0,
        messageList: [],
        message: {},
        datasend: '',
    }),
    mounted() {
    },
    components: {
        'janus-textroom': require('@/components/janus/JanusTextroom.vue').default,
    },
    computed: {
        urlParams() {
            return {code: this.chatName};
        },
        ...mapGetters({
            user: 'user',
        }),
        /*datasend: {
            get () {
                return this.$store.state.textroom.datasend
            },
            set (value) {
                this.$store.commit('textroom/datasend', value)
            }
        },*/
        /*message: {
            get () {
                return this.$store.state.textroom.message
            },
            set (value) {
                this.$store.commit('textroom/message', value)
            }
        },*/
    },
    methods: {
        trSendMsg() {
            this.$refs.textroom.trSendMsg(this.datasend); 
            this.datasend = '';
        },
        addNewMessage(newMessage) {
            this.messageList.push(newMessage);
        },
    },
    watch: {
        loading(load) {
            if (!load && this.paginationLength > this.page) {
                this.page++;
                this.loadItems();
            }
            if (!load) {
                for (let key in this.items) {
                    this.messageList.unshift(this.items[key]);
                }
                this.$refs.textroom.trScrollChat(this.chatName);
            }
        },
    },
}
</script>
