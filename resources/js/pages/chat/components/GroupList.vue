<template>
    <div class="group-list">

        <div class="top-box">
            <h2>Сообщения</h2>
        </div>
        <div class="block-box">
            <ul class="menu-list-link">
                <li>
                    <a href="#" class="menu-list-link__item" @click="showChats('personal')">
                        <i class="icon-list-ul icon" aria-hidden="true"></i>
                        <div class="menu-list-link__title-area">
                            <span class="menu-list-link__title">Личные чаты</span>
                        </div>
                        <span class="count" v-if="personalUnread">{{ personalUnread }}</span>
                    </a>

                </li>
                <!-- <li>
                    <a href="#" class="menu-list-link__item">
                        <i class="icon-star icon" aria-hidden="true"></i>
                        <span class="menu-list-link__title">Важные</span>
                    </a>
                </li>
                <li>
                    <a href="#" class="menu-list-link__item">
                        <i class="icon-comment-lines icon" aria-hidden="true"></i>
                        <span class="menu-list-link__title">Мои ответы</span>
                    </a>
                </li> -->
            </ul>
        </div>
        <!-- <div class="add-new-group" @click="addGroup">+ Добавить группу</div> -->
        <div class="group-list-area">
            <div class="group-list-area__title">Группы <button class="btn-round btn__add-user-group" @click="addGroup"><i class="icon-plus"></i></button></div>
            <div class="block-box">
                <form action="" class="search-form search-form__group search-form__active">
                    <i class="icon-search icons-search"></i>
                    <input type="text" class="inpt-search" placeholder="Поиск..." v-model="groupSearch">
                    <span class="search-clean" v-if="!!groupSearch" @click="groupSearch=''"><i class="icon-times icons-search"></i></span>
                </form>
                <div class="group-list-area__scroll">
                    <chat-list-groups @changeRoom="changeRoom" :key="chatlistSwitch" :filter="groupSearch" />
                </div>
            </div>
        </div>
        <div class="bottom-box">
            <div class="chat_cart">

                <chat-avatar :user="user" :added-class="'chat_cart__avatar__small'"/>

                <div class="chat_cart__avatar__description">
                    <div class="chat_cart__avatar__name">
                        <span class="chat_cart__name">{{ user.name }}</span>
                    </div>
                </div>
            </div>
        </div>
    </div>
</template>

<script>
import { mapGetters } from 'vuex'
export default {
    props: ['personalUnread'],
    data: () => ({
        chatlistSwitch: true,
        rooms: null,
        groupSearch: '',
    }),
    mounted() {
        let that = this;

        this.rooms = this.matrixClient.store.rooms;

        bus.$on('update-group-list', function () {
            that.updateGroups();
        });
    },
    components: {
        'chat-list-groups': require('./group-list/ChatListGroups.vue').default,
        'chat-avatar': require('@/components/chat/ChatAvatar.vue').default,
    },
    methods: {
        showChats(type = '') {
            bus.$emit('show-chatlist', type)
        },
        addGroup() {
            bus.$emit('show-modal', {modal: 'group-save'});
        },
        changeRoom(room) {
            this.$emit('changeRoom', room);
        },
        updateGroups() {
            this.chatlistSwitch = !this.chatlistSwitch;
        },
    },
    computed: {
        ...mapGetters({
            user: 'user',
            matrixClient: 'matrixClient',
        }),
    },
};
</script>