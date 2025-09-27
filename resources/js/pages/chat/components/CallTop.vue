<template>
    <div class="call-block-top" v-if="room">
        <i class="icon-phone" aria-hidden="true" @click="showCall"></i>
        <span class="call-user-info" @click="showCall">{{ room.title }}</span>
        <div class="info-group__count" v-if="false"><i class="icon-users-alt"></i> 3</div>
        <call-timer v-if="callNotification" :started-at="callNotification.created_at || callNotification.updated_at" :span-class="'call-block-top__time'"/>
        <!-- <button class="call-block-top__close-call" v-if="!join" @click="joinCall">Присоединиться</button> -->
        <!-- <button class="call-block-top__close-call" v-if="join">Завершить</button>
        <button class="call-block-top__close-call" v-else @click="joinCall">Присоединиться</button> -->
    </div>
</template>

<script>
import { mapGetters, mapState, mapActions } from 'vuex';

export default {
    props: ['modal'],
    data: () => ({
        room: null,
        join: false,
        janusUrl: ['wss://112-24.ru:8989', '/janus'],
        call: null,
        callNotification: null,
    }),
    mounted() {
        let that = this;
        this.room = this.modal.data.room;
        this.callNotification = this.notifications.filter(n => n.type == 'call' && n.model_id == this.room.id).pop();
    },
    components: {
        'call-timer': require('./CallTimer.vue').default,
    },
    methods: {
        ...mapActions({
            call: 'call/call'
        }),
        showCall() {
            // this.call({phone: '1003', name: null})
            // this.call({phone: '3500', name: null})

            // bus.$emit('hide-call', false);
        },
        // joinCall() {
        //     bus.$emit('show-modal', {modal: 'call', data: {room: this.room, title: this.room.title, join: true, janusUrl: this.janusUrl}});
        // },
    },
    beforeDestroy(){
        clearTimeout(this.timer);
    },
    computed: {
        ...mapGetters({
            user: 'user',
        }),
        ...mapGetters('notification', {
            notifications: 'list',
        }),
    },
    watch: {
        notifications() {
            this.callNotification = this.notifications.filter(n => n.type == 'call' && n.model_id == this.room.id).pop();
        },
    },
};
</script>
