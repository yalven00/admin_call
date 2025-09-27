<template>
    <div class="chat-list-area">
        <div class="top-box top-box__small-indents">
            <form action="" class="search-form">
                <i class="icon-search icons-search"></i>
                <input type="text" v-model="roomsearch" class="inpt-search" placeholder="Имя, должность, отдел...">
                <span class="search-clean">
                <i class="icon-times icons-search"></i>
                </span>
            </form>
            <button class="btn-round"><i class="icon-plus"></i></button>
        </div>
        <div class="chat-list">

            <!--<div class="chat_cart chat_cart__active chat_cart__no-read">
                <div class="chat_cart__avatar online">
                    <div class="chat_cart__avatar__img" style="background-image: url('img/user.jpeg')"></div>
                </div>

                <div class="chat_cart__avatar__description">
                    <div class="chat_cart__avatar__name">
                        <span class="chat_cart__name">Анастасия Павлова</span>
                    </div>
                    <div class="chat_cart__avatar__message">Текст, который должен быть</div>
                </div>

                <div class="chat_cart__time-count">
                    <div class="chat_cart__time">12:48</div>
                    <span class="count">2</span>
                </div>
            </div>-->

            <div class="chat_cart" :class="selectedRoom == room.id ? 'chat_cart__active' : ''" v-for="room in rooms" :key="room.id" @click="selectChat(room)">
                
                <chat-avatar :user="{name: room.name}"/>

                <div class="chat_cart__avatar__description">
                    <div class="chat_cart__avatar__name">
                        <span class="chat_cart__name">{{ room.name }}</span>
                    </div>
                    <div class="chat_cart__avatar__message"><!--Вы: Ахахах--></div>
                </div>

                <div class="chat_cart__time-count">
                    <div class="chat_cart__time"><!--Ср--></div>
                    <span class="count" v-if="room.notificationCounts && room.notificationCounts.total > 0">{{ room.notificationCounts.total }}</span>
                </div>
            </div>

        </div>
    </div>
</template>

<script>
import ChatList from './ChatList.js';
export default {
    props: ['chatListType'],
    mixins: [ChatList],
    mounted() {
        this.$emit('unread', this.unread);
    },
    computed: {
        unread() {
            return this.rooms.filter(r => r.notificationCounts && r.notificationCounts.total > 0).length;
        },
    },
    components: {
        'chat-avatar': require('@/components/chat/ChatAvatar.vue').default,
    },
    watch: {
        unread() {
            this.$emit('unread', this.unread);
        },
    },
}
</script>
