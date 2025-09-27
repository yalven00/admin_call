<template>
    <janus-textroom 
        :janus-url="janusUrl" 
        :room-name="roomName" 
        ref="notification"
        @newMessage="checkNotification"
        @updateParticipants="updateOnline"
        :post-url="'notification/log'"
    />
</template>

<script>
import { mapGetters, mapState, mapActions } from 'vuex'
export default {
    data: () => ({
        roomName: 'system_notification',
        janusUrl: ['wss://112-24.ru:8989', '/janus'],
    }),
    components: {
        'janus-textroom': require('@/components/janus/JanusTextroom.vue').default,
    },
    mounted(){
        let that = this;
        that.getNotifications();
        bus.$on('add-notify', function (data) {
            data.action = 'add';
            that.sendNotification(data);
        });
        bus.$on('update-notify', function (data) {
            data.action = 'update';
            that.sendNotification(data);
        });
        bus.$on('delete-notify', function (data) {
            data.action = 'delete';
            that.sendNotification(data);
        });
        bus.$on('reload-notify', function (data) {
            data.action = 'reload';
            that.sendNotification(data);
        });
        bus.$on('trigger-notify', function (data) {
            data.action = 'trigger';
            that.sendNotification(data);
        });
    },
    computed: {
        ...mapGetters('notification', {
            list: 'list',
        }),
        ...mapGetters({
            user: 'user',
        }),
    },
    methods: {
        ...mapActions('notification', [
            'set',
            'add',
            'del',
            'update',
            'setOnline',
        ]),
        getNotifications() {
            let that = this;
            that.axios.get('notification/list').then(response => {
                that.set(response.data.data);
            });
        },
        sendNotification(data = {}) {
            let to  = data?.to;
            delete data.to;
            this.$refs.notification.sendData(data, to ? to : null);
        },
        checkNotification(jsonData) {
            let data;
            let that = this;
            if (typeof jsonData === 'object') {
                if (jsonData?.message) {
                    try {
                        data = JSON.parse(jsonData?.message);
                    } catch (e) {
                        data = jsonData;
                    }
                } else {
                    data = jsonData;
                }
            } else {
                try {
                    data = JSON.parse(jsonData);
                } catch (e) {
                    data = {value: jsonData};
                }
            }

            if (data?.action == 'trigger' && data?.type) {
                bus.$emit(data.type);
            }

            let itemIndex = -1;
            if (data?.action == 'update' || data?.action == 'delete' || data?.type == 'new_messages') {
                itemIndex = that.list.findIndex(item => item?.type == data?.type 
                    && item?.model_type == data?.model_type
                    && item?.model_id == data?.model_id);
            }

            if (data?.type == 'new_messages' && data?.action != 'delete') {
                if (itemIndex != -1) {
                    let item = that.list[itemIndex];
                    item.value_num++;
                    item.value = '' + item.value_num;
                    data = item;
                } else {
                    let item = data;
                    item.value_num = 1;
                    item.value = '' + item.value_num;
                    data = item;
                }
            }
            if (data?.action == 'delete') {
                if (itemIndex != -1) {
                    that.del(itemIndex);
                }
            } else if (data?.action == 'update') {
                data.updated_at = (new Date()).toISOString();
                if (itemIndex != -1) {
                    that.update({key: itemIndex, val: data});
                } else {
                    that.add(data);
                }
            } else {
                this.add(data);
            }

            if (data?.type == 'print') {
                setTimeout(() => {
                    itemIndex = that.list.findIndex(item => item?.type == data?.type 
                        && item?.model_type == data?.model_type
                        && item?.model_id == data?.model_id);
                    if ((itemIndex != -1) && ((new Date()).valueOf() - (new Date(that.list[itemIndex].updated_at)).valueOf() >= 2500)) {
                        that.del(itemIndex);
                    }
                }, 3500);
            }
        },
        updateOnline(participants) {
            let online = {};
            for (var prop in participants) {
                try {
                    let propData = JSON.parse(prop);
                    online[propData.id] = participants[prop];
                } catch (e) {
                    online[prop] = participants[prop];
                }
            }
            this.setOnline(online);
        },
    },
}
</script>
