import { mapGetters, mapActions } from 'vuex'
export default {
    data: () => ({
        chat: null,
        roomList: [],
        roomNameList: {},
        selectedRoom: null,
        roomsearch: '',
        rooms: [],
        roomsCodeToId: {},
        counts: {},
        calls: {},
        sbUnreadSubscription: null,
    }),
    computed: {
        ...mapGetters({
            user: 'user',
            matrixClient: 'matrixClient',
        }),
        ...mapGetters('notification', {
            notifications: 'list',
        }),
    },
    mounted() {
        this.matrixClient.on('sync', () => {this.updateChatList(this.chatListType)})
        this.updateChatList(this.chatListType)
    },
    methods: {
        ...mapActions('notification', {
            findNotificatrion: 'find',
            deleteNotificatrion: 'del',
        }),
        selectChat(room) {
            this.selectedRoom = room;
            this.$emit('changeRoom', room);
        },
        readChat(roomId, dec = 0) {
            this.$api.chat.readMessages(roomId, dec);
        },
        updateChatList(type = '') {
            let rooms = !!this.rooms ? this.rooms.map(r => r.roomId) : [];
            this.rooms = this.matrixClient.getRooms().filter(room => room.selfMembership == 'join' && room.name.indexOf('Empty room') !== 0 && (type == 'personal' ? room.getMembers().map(m => m.name).indexOf(room.name) != -1 : room.getMembers().map(m => m.name).indexOf(room.name) == -1));

            if (this.rooms.map(r => r.roomId).filter(r => !rooms.includes(r)).length) {
                this.$api.call.getRoomsOnline().then(res => {
                    this.calls = res.data.reduce((a, v) => ({ ...a, [v.matrix_room]: v}), {});
                    this.rooms.forEach((room, key) => {
                        this.$set(room, 'call', this.calls?.[room.roomId] ? this.calls?.[room.roomId] : null);
                        this.$set(this.rooms, key, room);
                    });
                });
            }
        },
    },
    watch: {
        chatListType(type) {
            this.updateChatList(type)
        },
        roomsearch(search) {
            let that = this;
            that.roomList = [];
            that.rooms = [];
            that.roomNameList = {};
            setTimeout(() => {
                if (search != that.roomsearch) return;
                if (this.chatListType == 'personal') {
                    this.$api.user.find(search).then(response => {
                        if (search != that.roomsearch) return;
                        for (let item of response.data.data) {
                            if (!item.matrix_user) {
                                continue; 
                            }
                            that.rooms.push(item)
                            //that.$set(that.rooms, item.id, item);
                        }
                    });
                } else {
                    /*this.matrixClient.publicRooms({
                        limit: 50,
                        filter: {
                            generic_search_term: "курилка"
                        }
                    }).then(res => {console.log('!!!publick search', res)});*/
                }
            }, 500);
        },
        /*notifications() {
            if (this.readChat(this.selectedRoom?.id)) {
                return;
            }

            this.counts = {};
            this.calls = {};
            for (let nc in this.notifications) {
                let notification = this.notifications[nc];
                if (!this.rooms?.[notification.model_id]) {
                    continue;
                }
                switch (notification.type) {
                    case 'new_messages':
                        this.$set(this.counts, this.rooms[notification.model_id].code, notification.value_num);
                    break;
                    case 'call':
                        notification.time = '00:00';
                        this.$set(this.calls, this.rooms[notification.model_id].code, notification);
                    break;
                }
            }
        },*/
    },
    beforeDestroy(){
        // this.$supabase.removeSubscription(this.sbUnreadSubscription);
        this.sbUnreadSubscription = null;
    },
}