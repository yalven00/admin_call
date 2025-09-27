<template>
    <div>
        <janus-textroom 
            :janus-url="janusUrl" 
            :room-name="chatName" 
            ref="textroom"
            @newMessage="addNewMessage"
        />
        <janus-recordplay
            :janus-url="janusUrl" 
            ref="recordplay"
            @remoteAudio="showStream"
            @remoteVideo="showStream"
        />

        <v-list style="height: 726px" class="overflow-y-auto" :id="'chatroom_' + chatName">
            <v-list-item :style="(msg.name || msg.from) == user.name ? 'width: 78.5%; margin-left: 21.5%;' : 'width: 78.5%;'" v-for="( msg, km ) in messageList" :key="km">
                <v-list-item-content>
                    <v-list-item-title :class="(msg.name || msg.from) == user.name ? 'd-flex justify-end' : ''">[{{ msg.datetime || $helpers.parseTime(msg.created_at) }}]&nbsp;<b v-html="(msg.name || msg.from) == user.name ? 'Вы' : (msg.name || msg.from)" :style="'color:' + msg.color"></b></v-list-item-title>
                    <v-list-item-subtitle v-if="msg.onlyAudio && msg.recordingId" style="white-space: normal; border: 1px solid;" class="rounded pa-2 grey--text">
                        <audio
                            width="100%"
                            autoplay
                            controls
                            :id="'video_' + msg.recordingId"
                            @play="loadVideo(msg.recordingId)"
                            @ended="clearVideo(msg.recordingId)"
                        ></audio>
                    </v-list-item-subtitle>
                    <v-list-item-subtitle v-else-if="msg.recordingId" style="white-space: normal; border: 1px solid;" class="rounded pa-2 grey--text">
                        <video
                            width="100%"
                            autoplay
                            poster="https://i.pinimg.com/originals/e5/2b/fd/e52bfd6acb59a73d34b3371b8e39c265.png"
                            :id="'video_' + msg.recordingId"
                            @click="loadVideo(msg.recordingId)"
                            @ended="clearVideo(msg.recordingId)"
                        ></video>
                    </v-list-item-subtitle>
                    <v-list-item-subtitle v-else-if="msg.message" style="white-space: normal; border: 1px solid;" class="rounded pa-2 grey--text" v-html="msg.message"></v-list-item-subtitle>
                </v-list-item-content>
            </v-list-item>
        </v-list>
        <hr>
        <chat-form
            :janus-url="janusUrl"
            :room-name="chatName" 
            ref="chatform"
            @trSendMsg="trSendMsg"
        />
    </div>
</template>

<script>
import { mapGetters, mapState, mapActions } from 'vuex'
import { Janus } from 'janus-gateway';
export default {
    props: ['janusUrl', 'chatName'],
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

        videocam: 'videocam',
        videocamColor: '',
        hideLocalVideo: true,
        loadedRecords: {},
        recordingId: '',
    }),
    mounted() {
    },
    components: {
        'janus-textroom': require('@/components/janus/JanusTextroom.vue').default,
        'janus-recordplay': require('@/components/janus/JanusRecordplay.vue').default,
        'chat-form': require('./ChatForm.vue').default,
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
        trSendMsg(datasend = '') {
            this.$refs.textroom.trSendMsg(datasend);
        },
        addNewMessage(newMessage) {
            this.messageList.push(this.formatMessage(newMessage));
        },
        formatMessage(item = {}) {
            //message += Math.random();
            if (item.message != undefined && item.message.indexOf('<!--video_') === 0) {
                item['recordingId'] = /<!--video_(.*)-->/g.exec(item.message)[1];
                item['onlyAudio'] = false;
            } else if (item.message != undefined && item.message.indexOf('<!--audio_') === 0) {
                item['recordingId'] = /<!--audio_(.*)-->/g.exec(item.message)[1];
                item['onlyAudio'] = true;
            }
            return item;
        },
        loadVideo(recordingId = '') {
            this.recordingId = recordingId;
            document.getElementById('video_' + recordingId).srcObject = null;
            if (!document.getElementById('video_' + recordingId).srcObject) {
                this.$refs.recordplay.startPlayout(recordingId);
            }
        },
        clearVideo(recordingId = '') {
            document.getElementById('video_' + recordingId).srcObject = null;
        },
        showStream(stream) {
            let that = this;
            if (!document.getElementById('video_' + that.recordingId).srcObject) {
                document.getElementById('video_' + that.recordingId).srcObject = stream;
            } else {
                stream.getTracks().forEach(function(track) {
                    document.getElementById('video_' + that.recordingId).srcObject.addTrack(track.clone());
                });
            }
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
                    this.messageList.unshift(this.formatMessage(this.items[key]));
                }
                this.$refs.textroom.trScrollChat(this.chatName);
            }
        },
    },
}
</script>
