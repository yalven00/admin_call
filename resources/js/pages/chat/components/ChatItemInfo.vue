<template>
    <div class="content-info" v-if="chatInfo && chatInfo.open">
        <div class="top-box">
            <div class="close-btn btn__not-bg" @click="closePanel"><i class="icon-times"></i></div>
            <h3>Информация{{ chatInfo.room.type == 'public' ? ' о группе' : '' }}</h3>
        </div>
        <div class="user-info-block">
            <div class="user-info-block__avatar__img" style="/*background-image: url('img/user.jpeg')*/" v-if="chatInfo.room.type == 'personal'">
                <div class="chat_cart__avatar__img yellow">{{ $helpers.firstChar(chatInfo.room.name) }}</div>
            </div>
            <div class="user-info-block__name">{{ chatInfo.room.name }}</div>
            <!--<div class="user-info-block__status">online</div>-->
            <div class="user-info-block__active-button btn__not-bg" :class="{active: menu.room}" @click="openMenu('room')" v-if="chatInfo.room.isCreator">
                <i class="icon-ellipsis-v"></i>
                <ul class="chat_cart__active_menu" :class="{'active_menu-show': menu.room}">
                    <li class="chat_cart__active_menu__item remove" @click="editRoom();">Переименовать группу</li>
                </ul>
            </div>
        </div>

        <div class="info-group-button" v-if="chatInfo.room.type == 'public' && chatInfo.members">
            <div class="info-group__count"><i class="icon-users-alt"></i> {{ membersCount }} участников</div>
            <button v-if="chatInfo.room.isCreator" class="btn-round" @click="addMembers"><i class="icon-plus"></i></button>
        </div>

        <div class="user-group-list" v-if="chatInfo.room.type == 'public' && chatInfo.members">
            <div class="chat_cart" v-for="member in chatInfo.members" :key="member.userId">
                
                <chat-avatar :user="member"/>

                <div class="chat_cart__avatar__description">
                    <div class="chat_cart__avatar__name">
                        <span class="chat_cart__name tooltipe-hover" data-tooltipe="name">{{ member.name }}</span>
                    </div>
                    <div class="chat_cart__avatar__message" v-if="member.userId == chatInfo.room.getCreator()">Создатель группы</div>
                </div>
                <div class="chat_cart__tool"  v-if="chatInfo.room.isCreator && member.userId != chatInfo.room.getCreator()">
                    <div class="btn__not-bg btn-active-menu" :class="{active: menu[member.userId]}" @click="openMenu(member.userId)">
                        <i class="icon-ellipsis-v"></i>
                        <ul class="chat_cart__active_menu" :class="{'active_menu-show': menu[member.userId]}">
                            <li class="chat_cart__active_menu__item remove" @click="delMember(member.userId)">Удалить из группы</li>
                        </ul>
                    </div>
                </div>
                <span class="tooltipe tooltipe-name">{{ member.name }}</span>
            </div>
        </div>

        <div class="user-contact-block" v-if="chatInfo.room.type == 'personal' && personalUser">
            <div class="user-contact-block__item"><span class="user-contact-block__title">Телефон</span><span class="user-contact-block__text">{{ personalUser.number }}</span></div>
            <div class="user-contact-block__item"><span class="user-contact-block__title">E-mail</span><span class="user-contact-block__text">{{ personalUser.email }}</span></div>
            <div class="user-contact-block__item"><span class="user-contact-block__title">Должность</span><span class="user-contact-block__text">{{ personalUser.position }}</span></div>
            <div class="user-contact-block__item"><span class="user-contact-block__title">Отдел</span><span class="user-contact-block__text">{{ personalUser.department }}</span></div>
        </div>

        <!-- <div class="user-save-block">
            <ul class="menu-list-link">
                <li>
                    <a href="#" class="menu-list-link__item">
                        <i class="icon-file" aria-hidden="true"></i><span>28 Файлов</span>
                    </a>

                </li>
                <li>
                    <a href="#" class="menu-list-link__item">
                        <i class="icon-link-h" aria-hidden="true"></i><span>12 Ссылок</span>
                    </a>
                </li>
                <li>
                    <a href="#" class="menu-list-link__item">
                        <i class="icon-image-v" aria-hidden="true"></i><span>7 Фотографий</span>
                    </a>
                </li>

            </ul>
        </div> -->
    </div>
</template>

<script>
import { mapGetters } from 'vuex'
export default {
    props: ['chatInfo'],
    data: () => ({
        menu: {room: false},
        personalUser: null,
    }),
    mounted() {
        if (this.chatInfo?.members) {
            //this.chatInfo.members.map(member => {member.menu = false})
        }
        if (this.chatInfo.room.type == 'personal') {
            for (let userId in this.chatInfo.members) {
                if (userId != this.user.matrix_user) {
                    this.$api.user.getByMatrixUserId(userId).then(res => {
                        if (res.data?.data && res.data.data.length) {
                            this.personalUser = res.data.data[0];
                        }
                    });
                }
            }
        }
        //console.log('!!!chatInfo', this.chatInfo);
    },
    computed: {
        membersCount() {
            return Object.keys(this.chatInfo.members).length;
        },
        ...mapGetters({
            user: 'user',
            matrixClient: 'matrixClient',
        }),
    },
    components: {
        'chat-avatar': require('@/components/chat/ChatAvatar.vue').default,
    },
    methods: {
        closePanel() {
            this.$emit('closePanel');
        },
        openMenu(userId) {
            this.$set(this.menu, userId, !this.menu?.[userId]);
        },
        addMembers() {
            bus.$emit('show-modal', {modal: 'members-save', data: this.chatInfo.room});
        },
        delMember(userId) {
            this.matrixClient.kick(this.chatInfo.room.roomId, userId).then(() => setTimeout(() => bus.$emit('update-members-list'), 500));
        },
        editRoom() {
            bus.$emit('show-modal', {modal: 'group-save', data: this.chatInfo.room});
        },
    },
    watch: {
        
    },
}
</script>
<style scoped>
.user-info-block__active-button .chat_cart__active_menu {
    display: none;
}
.user-info-block__active-button .chat_cart__active_menu.active_menu-show {
    display: unset;
}
</style>