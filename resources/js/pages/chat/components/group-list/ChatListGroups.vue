<template>
    <ul class="menu-list-link">
        <li :class="selectedRoom == room.id ? 'active' : ''" v-for="room in rooms" :key="room.code" v-show="!filter || (room.name.toLowerCase().indexOf(filter.toLowerCase()) != -1)">
            <a href="#" class="menu-list-link__item" @click="selectChat(room)">
                <div class="menu-list-link__title-area"><span class="menu-list-link__title">{{ room.name }}</span></div>
                <span class="count" v-if="room.notificationCounts.total > 0">{{ room.notificationCounts.total }}</span>
                <call-timer v-if="room.call" :started-at="room.call.created_at || room.call.updated_at"/>
            </a>
        </li>
    </ul>
</template>

<script>
import { mapGetters, mapState, mapActions } from 'vuex'
import ChatList from '../ChatList.js';
export default {
    props: ['filter'],
    data: () => ({
    }),
    mixins: [ChatList],
    components: {
        'call-timer': require('../CallTimer.vue').default,
    },
    computed: {
        ...mapGetters({
            matrixClient: 'matrixClient',
        }),
    },
    beforeDestroy() {
        if (this.room) {
            this.room.removeAllListeners("Room.receipt");
        }
    },
}
</script>
