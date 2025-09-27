<template>
    <div class="container-content" :class="{'active-call': modal && modal.modal == 'call'}">
        <call-window/>
        <call-top v-if="modal && modal.modal == 'call'" :modal="modal" :key="modal.data.room.id" />
        <group-list ref="grouplist" @changeRoom="room => {changeRoom(room); chatType='public';}" v-if="user.id" :personal-unread="personalUnread" />
        <div class="content-area">
            <chat-list-personal v-if="matrixClient" v-show="chatListType == 'personal'"
                chat-list-type="personal"
                ref="chatlist"
                @changeRoom="room => {chatType='personal'; changeRoom(room);}"
                @unread="personalUnread = $event"
                />
            <!-- <chat-item
                v-for="roomName in roomList"
                :key="roomName"
                :opened="!!selectedRoom && selectedRoom.roomId == roomName"
                :janus-url="janusUrl"
                :chat-name="selectedRoom ? selectedRoom.code : null"
                :room="selectedRoom"
                :chat-title="selectedRoomName"
                :left-panel="!!chatListType"
                :right-panel="openInfoPanel"
                :chat-type="chatType"
                @leaveRoom="leaveRoom"
                @infoPanel="infoPanel"
            /> -->
            <!-- <chat-item
                v-if="selectedRoom"
                :left-panel="!!chatListType"
                :right-panel="openInfoPanel"
                :janus-url="janusUrl"
                :key="selectedRoom"
                :chat-name="selectedRoom"
                :chat-title="selectedRoomName"
                @leaveRoom="leaveRoom"
                @infoPanel="infoPanel"
            /> -->
            <chat-item
                v-if="selectedRoom"
                :key="selectedRoom.roomId"
                :opened="true"
                :chat-name="selectedRoom.code"
                :room="selectedRoom"
                :chat-title="selectedRoomName"
                :left-panel="!!chatListType"
                :right-panel="openInfoPanel"
                :chat-type="chatType"
                @leaveRoom="leaveRoom"
                @infoPanel="infoPanel"
            />
            <chat-item-info
                v-if="openInfoPanel"
                :chat-info="chatInfoData"
                @closePanel="openInfoPanel = false"
            />
            <!--<div class="content-info">
                <div class="top-box">
                    <div class="close-btn btn__not-bg"><i class="icon-times"></i></div>
                    <h3>Информация</h3>
                </div>
                    <div class="user-info-block">
                        <div class="user-info-block__avatar__img" style="background-image: url('img/user.jpeg')"></div>
                        <div class="user-info-block__name">Анастасия Павлова</div>
                        <div class="user-info-block__status">online</div>
                        <div class="user-info-block__active-button btn__not-bg"><i class="icon-ellipsis-v"></i></div>
                    </div>

                    <div class="user-contact-block">
                        <div class="user-contact-block__item"><span class="user-contact-block__title">Телефон</span><span class="user-contact-block__text">+7 (956) 555 32 21</span></div>
                        <div class="user-contact-block__item"><span class="user-contact-block__title">E-mail</span><span class="user-contact-block__text">anasta@dls.com</span></div>
                        <div class="user-contact-block__item"><span class="user-contact-block__title">Должность</span><span class="user-contact-block__text">Директор</span></div>
                        <div class="user-contact-block__item"><span class="user-contact-block__title">Отдел</span><span class="user-contact-block__text">Отдел продаж</span></div>
                    </div>

                    <div class="user-save-block">
                        <ul class="menu-list-link">
                            <li>
                                <a href="#" class="menu-list-link__item">
                                    <i class="icon-file"></i><span>28 Файлов</span>
                                </a>

                            </li>
                            <li>
                                <a href="#" class="menu-list-link__item">
                                    <i class="icon-link-h"></i><span>12 Ссылок</span>
                                </a>
                            </li>
                            <li>
                                <a href="#" class="menu-list-link__item">
                                    <i class="icon-image-v"></i><span>7 Фотографий</span>
                                </a>
                            </li>

                        </ul>
                    </div>
            </div>-->
        </div>
    </div>
</template>

<script>
import { mapGetters, mapState, mapActions } from 'vuex'
export default {
    data: () => ({
        janusUrl: ['wss://112-24.ru:8989', '/janus'],
        roomList: [],
        //roomName: '',
        selectedRoom: null,
        selectedRoomName: '',
        chatListType: '',
        chatInfoDataList: {},
        chatInfoData: {},
        openInfoPanel: false,
        infoKey: '',
        chatType: null,
        personalUnread: 0,
    }),
    mounted() {
        let that = this;
        bus.$on('show-chatlist', function (type) {
            if (type) {
                that.chatListType = type;
            } else {
                that.chatListType = 'all';
            }
        });
        bus.$on('leaveCall', function (data) {
            if (data.last) {
                bus.$emit('delete-notify', {
                    room: data.room,
                    type: 'call',
                    model_type: 'chat',
                    model_id: data.room,
                    user_id: 0,
                    value: '' + that.user.id,
                    value_num: that.user.id,
                });
            }
        });
    },
    beforeDestroy(){
        bus.$off('leaveCall');
    },
    components: {
        'group-list': require('./components/GroupList.vue').default,
        'chat-list-personal': require('./components/ChatListPersonal.vue').default,
        'chat-item': require('./components/ChatItem.vue').default,
        'chat-item-info': require('./components/ChatItemInfo.vue').default,
        'call-top': require('@/pages/chat/components/CallTop.vue').default,
        'call-window': require("@/components/call/Window.vue").default,
        // 'chat-list': require('./components/chat/ChatList.vue').default,
        // 'videoroom': require('./components/Videoroom.vue').default,
        // 'recordplay': require('./components/Recordplay.vue').default,
    },
    methods: {
        async changeRoom(room) {
            if (this.chatType == 'personal' && !room.roomId) {
                await this.matrixClient.createRoom({
                    visibility: 'private',
                    is_direct: true,
                    preset: 'trusted_private_chat',
                    invite: [room.matrix_user],
                    initial_state: [{
                        type: "m.room.guest_access",
                        state_key: "",
                        content:{guest_access: "can_join"}
                    }]
                }).then(response => {
                    room = this.matrixClient.getRoom(response.room_id);
                    if (this.matrixClient.crypto) {
                        this.matrixClient.sendStateEvent(
                            response.room_id, 'm.room.encryption', ROOM_CRYPTO_CONFIG,
                        );
                        this.matrixClient.setRoomEncryption(
                            response.room_id, ROOM_CRYPTO_CONFIG,
                        );
                    }
                });
            }
            if (room.getCreator() == this.user.matrix_user) {
                room.isCreator = true;
            }
            this.selectedRoom = room;
            if (this.selectedRoom.roomId == '') return;
            if (this.roomList.indexOf(this.selectedRoom.roomId) == -1) {
                this.roomList.push(this.selectedRoom.roomId);
            }
            if (!(this.selectedRoomName = this.$refs.chatlist?.roomNameList?.[this.selectedRoom.roomId])) {
                this.selectedRoomName = this.$refs.grouplist?.roomNameList?.[this.selectedRoom.roomId]
            }
            this.chatListType = '';
            this.chatInfoData = this.chatInfoDataList[this.selectedRoom.roomId];
        },
        leaveRoom(roomName = '') {
            this.selectedRoom = null;
            this.roomList = this.roomList.filter(room => room != roomName);
        },
        infoPanel(data) {
            if (this.openInfoPanel != data.open) {
                this.openInfoPanel = data.open;
            }
            if (data.open && data?.room) {
                this.chatInfoDataList[data.room.roomId] = data;
            }
            this.chatInfoData = data;
        }
    },
    computed: {
        ...mapGetters({
            user: 'user',
            modal: 'modal',
            matrixClient: 'matrixClient',
        }),
    },
}
</script>
