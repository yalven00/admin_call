<template>
    <div class="chat-content" :class="{'chat-content__73': leftPanel && !rightPanel, 'chat-content__2-3': !leftPanel && rightPanel, 'chat-content__1': !leftPanel && !rightPanel}" v-show="opened">
        <div class="top-box">
            <div class="tob-box__row">
                <div class="tob-box__name-user">
                    <h2>{{ room.name }}</h2>
                    <div class="top-info-group-button" v-if="chatType == 'public'">
                        <div class="info-group__count"><i class="icon-users-alt"></i> {{ membersCount }}</div>
                        <button v-if="room.isCreator" class="btn-round" @click="addMembers"><i class="icon-plus"></i></button>
                    </div>
                    <div class="writing join-to-call" v-if="room.call && !windowOpen" @click="startCall">{{ chatType == 'public' ? 'Групповой звонок' : 'Звонок' }} <call-timer :started-at="room.call.created_at || room.call.updated_at" :span-class="''"/></div>
                    <div class="writing" v-if="somePrinting">Печатает...</div>
                </div>
                <div class="active-button-list">
                    <button class="btn__not-bg" @click="startCall" v-if="!windowOpen"><i class="icon-phone"></i></button>
                    <button class="btn__not-bg" @click="leaveChat"><i class="icon-signout"></i></button>
                    <button class="btn__not-bg" :class="{'btn-show-answer-active': rightPanel}" @click="sendPanelInfo(true)"><i class="icon-web-section"></i></button>
                    <!--<button class="btn__not-bg"><i class="icon-search"></i></button>
                    <button class="btn__not-bg"><i class="icon-phone"></i></button>
                    <div class="btn__not-bg btn-active-menu"><i class="icon-ellipsis-v"></i>
                        <ul class="chat_cart__active_menu">
                            <li class="chat_cart__active_menu__item remove" @click="leaveChat">Выйти</li>
                            <li class="chat_cart__active_menu__item">Копировать</li>
                            <li class="chat_cart__active_menu__item">Редактировать</li>
                            <li class="chat_cart__active_menu__item remove">Удалить</li>
                        </ul>
                    </div>
                    <button class="btn__not-bg btn-show-answer-active"><i class="icon-web-section"></i></button>-->
                </div>
            </div>
        </div>

        <div class="block-box block-message-content">
            <div class="block-message-content__scroll" :id="'chatroom_' + $helpers.md5(room.roomId)">
            <!-- <div class="hr-message__new"><span class="hr-message__text">Предыдущие сообщения. Загрузка...</span></div> -->
            <div class="block-message__not-message" v-if="isNewChat">Вы еще не общались с этим человеком</div>
            <template v-for="( msg, km ) in timeline" v-if="msg.formated">
                <div class="hr-message" :key="'day_'+km" v-if="!km || timeline[km - 1].formated && msg.formated.formatDate != timeline[km - 1].formated.formatDate"><span class="hr-message__text">{{ msg.formated.formatDate }}{{ today == msg.formated.formatDate ? ' (Сегодня)' : '' }}</span></div>

                <div class="chat_cart chat_cart__message" :key="msg.formated.event_id" ref="messages" :id="msg.formated.event_id">

                    <div class="chat_cart__avatar">
                        <div class="chat_cart__avatar__img" :style="{backgroundColor: $helpers.colorFromString(msg.formated.name || msg.formated.from)}">{{ $helpers.firstChar(msg.formated.name || msg.formated.from) }}</div>
                    </div>

                    <div class="chat_cart__avatar__description">
                        <div class="chat_cart__avatar__name">
                            <span class="chat_cart__name" v-html="msg.formated.self ? 'Вы' : (members[msg.formated.userId] ? members[msg.formated.userId].name : msg.formated.userId)" :style="'color:' + msg.formated.color"></span>
                            <span class="chat_cart__time">{{ msg.formated.time }}</span>
                        </div>

                        <div class="chat_cart__avatar__message" v-if="msg.formated.message" v-html="msg.formated.message"></div>
                        
                        <div class="chat_cart__message-forward" v-if="msg.formated.links" v-for="(link, key) in msg.formated.links" :key="key">
                            <a :href="link" target="_blank">{{ link }}</a>
                            <div class="chat_cart__message-link__title" v-if="urlPreview[link] && urlPreview[link]['og:title']">{{ urlPreview[link]['og:title'] }}</div>
                            <div class="chat_cart__message-link__description" v-if="urlPreview[link] && urlPreview[link]['og:description']">{{ urlPreview[link]['og:description'] }}</div>
                        </div>

                        <div class="chat_cart__galery">
                            <file v-for="(file, fileKey) in msg.formated.files" :key="`${file.format}_${fileKey}`" v-if="file.format == 'image' || file.format == 'video'" :file=file :hide-remove="true" />
                        </div>

                        <div class="chat_cart__file-list">
                            <file v-for="(file, fileKey) in msg.formated.files" :key="`${file.format}_${fileKey}`" v-if="file.format != 'image' && file.format != 'video'" :file=file :hide-remove="true" />
                        </div>
                    </div>

                    <div class="chat_cart__active-btn">
                        <!-- <button class="btn__not-bg"><i class="icon-share"></i></button>
                        <button class="btn__not-bg"><i class="icon-comment-lines"></i></button> -->
                        <div v-if="msg.formated.self" class="btn__not-bg btn-active-menu" :class="{active: msg.formated.menuEdit}" @click="menuEdit(km)"><i class="icon-ellipsis-v"></i>
                            <ul class="chat_cart__active_menu" :class="{'active_menu-show': msg.formated.menuEdit}">
                                <!-- <li class="chat_cart__active_menu__item">Копировать</li> -->
                                <li class="chat_cart__active_menu__item" v-if="msg.formated.self" @click="menuReplace(msg)">Редактировать</li>
                                <li class="chat_cart__active_menu__item remove" v-if="msg.formated.self" @click="menuDelete(msg)">Удалить</li>
                            </ul>
                        </div>
                        <!-- <button class="btn__not-bg"><i class="icon-star"></i></button> -->
                    </div>
                </div>

                <div class="hr-message__new" v-if="msg.formated.event_id == fullyRead"><span class="hr-message__text">Новые сообщения</span></div>
            </template>
            </div>
        </div>

        <div class="block-box block-message-content" v-if="false">
            <div class="block-message-content__scroll" :id="'chatroom_' + $helpers.md5(room.roomId)">
            <!-- <div class="hr-message__new"><span class="hr-message__text">Предыдущие сообщения. Загрузка...</span></div> -->
            <template v-for="( msg, km ) in messageList">
                <div class="hr-message" :key="'day_'+km" v-if="!km || msg.formatDate != messageList[km - 1].formatDate"><span class="hr-message__text">{{ msg.formatDate }}{{ today == msg.formatDate ? ' (Сегодня)' : '' }}</span></div>

                <div class="message-call" :class="msg.status == 'start' ? '' : 'message-call__end'" :key="'call_'+km" v-if="msg.call">
                    <div class="message-call__info">
                        <div class="message-call__type">
                            {{ (msg.name || msg.from) == user.name ? 'Вы' : (msg.name || msg.from) }}
                            {{ msg.status == 'start' ? (msg.master ? 'создал' : 'присоединился к') : (msg.master ? 'завершил' : 'покинул') }}
                            {{ msg.onlyAudio ? 'аудио' : 'видео' }}
                            {{ msg.status == 'start' && !msg.master ? 'звоноку' : 'звонок' }}
                        </div>
                        <button class="btn__not-bg" @click="startCall" v-if="msg.status == 'start' && msg.master && !msg.self"><i class="icon-phone"></i></button>
                    </div>
                    <div class="message-call__time" v-if="msg.call">{{ msg.time }}</div>
                </div>
                <div class="chat_cart chat_cart__message" :key="msg.event_id" v-else>

                    <div class="message-call__info" v-if="msg.call">
                        <div class="message-call__type">
                            {{ msg.status == 'start' ? (msg.master ? 'Исходящий' : 'Входящий') : 'Завершенный' }} звонок
                        </div>
                    </div>
                    <div class="message-call__time" v-if="msg.call">{{ msg.time }}</div>

                    <div class="chat_cart__avatar" v-if="!msg.call">
                        <div class="chat_cart__avatar__img" :style="{backgroundColor: $helpers.colorFromString(msg.name || msg.from)}">{{ $helpers.firstChar(msg.name || msg.from) }}</div>
                    </div>

                    <div class="chat_cart__avatar__description" v-if="!msg.call">
                        <div class="chat_cart__avatar__name">
                            <span class="chat_cart__name" v-html="msg.self ? 'Вы' : (members[msg.userId] ? members[msg.userId].name : msg.userId)" :style="'color:' + msg.color"></span>
                            <span class="chat_cart__time">{{ msg.time }} ({{ msg.event_id }})</span>
                        </div>

                        <div class="chat_cart__avatar__message" v-if="msg.message" v-html="msg.message"></div>
                        
                        <div class="chat_cart__message-forward" v-if="msg.links" v-for="(link, key) in msg.links" :key="key">
                            <a :href="link" target="_blank">{{ link }}</a>
                            <div class="chat_cart__message-link__title" v-if="urlPreview[link] && urlPreview[link]['og:title']">{{ urlPreview[link]['og:title'] }}</div>
                            <div class="chat_cart__message-link__description" v-if="urlPreview[link] && urlPreview[link]['og:description']">{{ urlPreview[link]['og:description'] }}</div>
                        </div>

                        <div class="chat_cart__galery">
                            <file v-for="(file, fileKey) in msg.files" :key="`${file.format}_${fileKey}`" v-if="file.format == 'image' || file.format == 'video'" :file=file :hide-remove="true" />
                        </div>

                        <div class="chat_cart__file-list">
                            <file v-for="(file, fileKey) in msg.files" :key="`${file.format}_${fileKey}`" v-if="file.format != 'image' && file.format != 'video'" :file=file :hide-remove="true" />
                        </div>
                    </div>

                    <div class="chat_cart__active-btn">
                        <!-- <button class="btn__not-bg"><i class="icon-share"></i></button>
                        <button class="btn__not-bg"><i class="icon-comment-lines"></i></button> -->
                        <div v-if="msg.self" class="btn__not-bg btn-active-menu" :class="{active: msg.menuEdit}" @click="menuEdit(km)"><i class="icon-ellipsis-v"></i>
                            <ul class="chat_cart__active_menu" :class="{'active_menu-show': msg.menuEdit}">
                                <!-- <li class="chat_cart__active_menu__item">Копировать</li> -->
                                <li class="chat_cart__active_menu__item" v-if="msg.self" @click="menuReplace(msg)">Редактировать</li>
                                <li class="chat_cart__active_menu__item remove" v-if="msg.self" @click="menuDelete(msg)">Удалить</li>
                            </ul>
                        </div>
                        <!-- <button class="btn__not-bg"><i class="icon-star"></i></button> -->
                    </div>
                </div>

                <div class="hr-message__new" v-if="msg.event_id == fullyRead"><span class="hr-message__text">Новые сообщения</span></div>
            </template>
            </div>
        </div>


        <chat-item-print v-if="room" :room="room" :members="members" @printing="printing"/>
        <chat-form
            v-if="room"
            :room="room"
            :replaceItem="replaceItem"
            ref="chatform"
            @sendMsg="sendMsg"
            @print="print"
            @joinCall="joinCall"
            @clearReplace="replaceItem = null"
        />
    </div>
</template>

<style scoped>
.message-call__end {
  border-color: #59CD8C;
}
.chat-content__1 {
    width: 100%;
}
.chat-content__73 {
    width: 73%;
}
.chat_cart__message-forward {
    width: 100%;
}
</style>

<script>
import objectAssign from 'object-assign';
import { mapGetters, mapState, mapActions } from 'vuex'
import { MatrixEvent, MatrixEventEvent } from "matrix-js-sdk";
//import { Direction } from "matrix-js-sdk/src/models/event-timeline";
export default {
    props: ['janusUrl', 'chatName', 'room', 'opened', 'leftPanel', 'rightPanel', 'chatType'],
    data: () => ({
        path: '',
        messages: {
            createSuccess: "Сообщение отправлено",
        },
        dialog: false,

        chatId: 0,
        messageList: [],
        messageLinks: {},
        message: {},

        videocam: 'videocam',
        videocamColor: '',
        hideLocalVideo: true,
        loadedRecords: {},
        recordingId: '',
        chatTitle: '',
        members: [],
        membersCount: 0,
        somePrinting: false,
        currentDate: null,
        today: null,
        callNotification: null,
        scrollTop: null,
        scrollHeight: null,
        scrollElament: null,
        currentPage: 1,
        sbChatTable: null,
        sbChatSubscription: null,
        prevToken: null,
        load: false,
        fullHistory: false,
        //markRead: false,
        files: {},
        lastDate: null,
        relationItems: {},
        replaceItem: null,
        roomSip: null,
        urlPreview: {},
        fullyRead: null,
        timeline: [],
        scrollToNew: true,
        isNewChat: true,
    }),
    async mounted() {
        if (this.matrixClient.crypto) {
            /*await this.matrixClient.sendStateEvent(
                this.room.roomId, 'm.room.encryption', ROOM_CRYPTO_CONFIG,
            );
            await this.matrixClient.setRoomEncryption(
                this.room.roomId, { algorithm: 'm.megolm.v1.aes-sha2' },
            );*/

            let members = (await this.room.getEncryptionTargetMembers()).map(x => x["userId"])
            let memberkeys = await this.matrixClient.downloadKeys(members);
            for (const userId in memberkeys) {
              for (const deviceId in memberkeys[userId]) {
                await this.matrixClient.setDeviceVerified(userId, deviceId);
              }
            }
            await this.matrixClient.setRoomEncryption(this.room.roomId, { algorithm: 'm.megolm.v1.aes-sha2' })

            this.room.decryptAllEvents();
        }

        console.log('!!!room', this.room);

        this.fullyRead = this.room.getAccountData('m.fully_read')?.getContent().event_id;
        this.room.on("Room.accountData", event => {
            if (event.getType() == 'm.fully_read') {
                this.fullyRead = event.getContent().event_id
            }
        });
        
        bus.$on('removeSipRoom', number => {
            this.$api.call.removeSipRoomByMatrixId(this.room.roomId);
            this.matrixClient.sendEvent(this.room.roomId, 'dls.call.end', {});
        });

        let that = this;
        this.path = `chatrooms/${this.room.id}/messages`;
        this.room.type = this.chatType;
        this.loadItems();
        this.today = this.currentDate = (new Date()).toLocaleDateString('ru', {day: 'numeric', month: 'long'});
        this.chatTitle = this.room.title;
        this.scrollElament = document.getElementById('chatroom_' + this.$helpers.md5(this.room.roomId));
        bus.$on('update-members-list', () => {
            this.loadMembers();
        });
        this.loadMembers();
        bus.$on('send-record', function (datasend = {}) {
            that.sendMsg(datasend);
        });
        //this.callNotification = this.notifications.filter(n => n.type == 'call' && n.model_id == this.room.id).pop();

        this.timeline = this.room.timeline;
        
        this.room.timeline.forEach(message => this.fromTimeline(message));
        this.room.on("Room.timeline", (message, room, toStartOfTimeline) => this.fromTimeline(message));
        this.loadUnread();
        this.scrollElament.addEventListener('scroll', () => {
            if (this.scrollElament.scrollTop < 50) {
                this.matrixClient.scrollback(this.room, 20)
            }

            this.markRead();
        });

        document.removeEventListener('click', this.fileMenu);
        document.addEventListener('click', this.fileMenu);
        //(e) => {if (e.type == 'click' && Array.from(e.target.classList).includes('chat_cart__active_menu__item')) {console.log([].indexOf.call(e.target.parentNode.children, e.target));}}
        //, false);
    },
    beforeDestroy(){
        this.room.removeAllListeners("Room.timeline");
        bus.$off('removeSipRoom');
    },
    components: {
        'chat-form': require('./chat-item/ChatForm.vue').default,
        'chat-item-print': require('./chat-item/ChatItemPrint.vue').default,
        'call-timer': require('./CallTimer.vue').default,
        'file': require('@/components/files/File.vue').default,
    },
    computed: {
        urlParams() {
            return {'sortBy[]': 'created_at', 'sortDesc[]': 'true'};
        },
        ...mapGetters({
            user: 'user',
            online: 'online',
            matrixClient: 'matrixClient',
        }),
        ...mapGetters('notification', {
            notifications: 'list',
        }),
        ...mapGetters({
            windowOpen: 'call/windowOpen',
            callUsers: 'call/users',
        }),
    },
    methods: {
        loadItems() {

        },
        ...mapActions({
            setOnline: 'setOnline',
            call: 'call/call',
            setCallUsers: 'call/setUsers',
        }),
        printing(yes = false) {
            this.somePrinting = yes;
        },
        print() {
            this.matrixClient.sendTyping(this.room.roomId, true, 3000);
        },
        joinCall() {
            let that = this;
            bus.$emit('update-notify', {
                room: that.room.id,
                type: 'call',
                model_type: 'chat',
                model_id: that.room.id,
                user_id: 0,
                /*value: '' + that.user.id,
                value_num: that.user.id,*/
                created_by: that.user.id,
            });
        },
        sendMsg(datasend = {}) {
            let that = this;

            if (datasend?.files && datasend.files.length) {
                this.matrixClient.sendEvent(this.room.roomId, 'm.room.message', {
                    body: datasend.message,
                    msgtype: 'm.text',
                }).then(res => {
                    for (let file of datasend.files) {
                        let mimeParts = file.type.split('/');
                        let msgtype = ['image', 'audio', 'video'].indexOf(mimeParts[0]) != -1 ? `m.${mimeParts[0]}` : 'm.file';
                        this.matrixClient.sendMessage(this.room.roomId, Object.assign({
                            body: file.name,
                            info: {
                                mimetype: file.type,
                                size: file.size,
                            },
                            msgtype,
                            url: file.url,
                            part_of_event: res.event_id,
                        }, file?.record ? {record: true} : {}));
                    }
                });
            } else if (this.replaceItem) {
                this.matrixClient.sendMessage(this.room.roomId, {
                    "body": " * " + datasend.message,
                    "msgtype": "m.text",
                    "m.new_content": {
                        "body": datasend.message,
                        "msgtype": "m.text"
                    },
                    "m.relates_to": {
                        "rel_type": "m.replace",
                        "event_id": this.replaceItem.event_id
                    }
                });
                this.replaceItem = null;
            } else {
                this.matrixClient.sendMessage(this.room.roomId, {
                    body: datasend.message,
                    msgtype: 'm.text',
                });
            }
        },
        callEvents(message) {
            if (!['dls.call.start', 'dls.call.join', 'dls.call.leave', 'dls.call.end'].includes(message.getType())) {
                return;
            }
            let data = message.getContent();
            switch(message.getType()) {
                case 'dls.call.start':
                    this.$set(this.room, 'call', data.call);
                break;
                case 'dls.call.end':
                    this.$set(this.room, 'call', null);
                break;
            }
        },
        fromTimeline(message) {
            let formatMessage = this.checkMessage(message);
            if (formatMessage) {
                this.messageLinks[formatMessage.event_id] = formatMessage;
                message.formated = formatMessage;
            }
        },
        checkMessage(message) {
            if (this.checkReplace(message) || message.getType() != 'm.room.message') {
                return false;
            }

            let formatMessage = this.formatMessage(message);
            if (!!this.messageLinks?.[formatMessage.event_id]) {
                if (this.messageLinks[formatMessage.event_id]?.files && formatMessage?.files) {
                    this.messageLinks[formatMessage.event_id].files = this.messageLinks[formatMessage.event_id].files.concat(formatMessage.files);
                } else {
                    this.messageLinks[formatMessage.event_id] = Object.assign(this.messageLinks[formatMessage.event_id], formatMessage);
                }
                return false;
            }
            return formatMessage;
        },
        checkReplace(message) {
            var replace = false;
            var replaceType = null;
            var replaceEventId = message.event.event_id;
            var replaceContent = message.getContent();
            if (message.getRelation() && message.getRelation().rel_type == 'm.replace')
            {
                replaceType = 'edit';
                replaceEventId = message.getRelation().event_id;
                replaceContent = message.getContent()['m.new_content'];
            }
            else if (message.getType() === 'm.room.redaction') {
                replaceType = 'delete';
                replaceEventId = message.event.redacts;
                replaceContent = message.getContent();
            }

            if (replaceType) {
                if (this.relationItems?.[replaceEventId]) {
                    if (message.getDate().valueOf() > this.relationItems[replaceEventId].getDate().valueOf()) {
                        this.relationItems[replaceEventId] = message;
                        replace = true;
                    }
                } else {
                    this.relationItems[replaceEventId] = message;
                    replace = true;
                }
                if (replace && this.messageLinks?.[replaceEventId]) {
                    Object.assign(this.messageLinks[replaceEventId].content, replaceContent);
                    this.messageLinks[replaceEventId].message = replaceContent.body;
                    this.$set(this.messageList, this.messageList.findIndex(m => m.event_id == replaceEventId), this.messageLinks[replaceEventId]);
                }
                return true;
            } else if (this.relationItems[message.event.event_id]) {
                Object.assign(message.getContent(), message.getContent()['m.new_content']);
            }

            /*if (message.getRelation() && message.getRelation().rel_type == 'm.replace') {
                if (this.relationItems?.[message.getRelation().event_id]) {
                    if (message.getDate().valueOf() > this.relationItems[message.getRelation().event_id].getDate().valueOf()) {
                        this.relationItems[message.getRelation().event_id] = message;
                        replace = true;
                    }
                } else {
                    this.relationItems[message.getRelation().event_id] = message;
                    replace = true;
                }
                if (replace && this.messageLinks?.[message.getRelation().event_id]) {
                    Object.assign(this.messageLinks[message.getRelation().event_id].content, message.getContent()['m.new_content']);
                    this.messageLinks[message.getRelation().event_id].message = message.getContent()['m.new_content'].body;
                    this.$set(this.messageList, this.messageList.findIndex(m => m.event_id == message.getRelation().event_id), this.messageLinks[message.getRelation().event_id]);
                }
                return true;
            } else if (this.relationItems[message.event.event_id]) {
                Object.assign(message.getContent(), message.getContent()['m.new_content']);
            }*/
            return false;
        },
        formatMessage(message) {
            if (this.isNewChat) {
                this.isNewChat = false;
            }
            let event = message.event;
            let content = message.getContent();
            let item = Object.assign({}, event, {
                event_id: event.event_id,
                userId: event.sender,
                message: content.body,
                created_at: event.origin_server_ts,
                user_id: event.sender,
                self: event.sender == this.user.matrix_user,
            });

            if (!!content.part_of_event/* || content.msgtype != 'm.text'*/) {
                let files = [];
                if (!this.files[content.part_of_event]) {
                    this.files[content.part_of_event] = [];
                }
                let file = content;
                let mimeParts = file.info.mimetype.split('/');
                file.event_id = event.event_id;
                file.type = file.info.mimetype;
                file.format = mimeParts[0];
                file.extension = mimeParts[1];
                if (file.extension.length > 4) {
                    file.extension = file.body.split('.').slice(-1)[0];
                }
                file.size = file.info.size;
                file.title = file.body;
                file.src = this.matrixClient.mxcUrlToHttp(file.url);
                return {event_id: content.part_of_event, files: [file]};
            }

            if (item?.message) {
                let links = [];
                item.message = item.message.split(' ').map(word => {
                    if (word.startsWith('http')) {
                        this.matrixClient.getUrlPreview(word, 0, res => {
                            this.$set(this.urlPreview, word, res);
                        }).then(res => {
                            if (!this.urlPreview[word]) {
                                this.$set(this.urlPreview, word, res);
                            }
                        });
                        links.push(word);
                        return '<a href ="' + word + '" target="_blank">' + word + '</a>';
                    } else {
                        return word;
                    }
                }).join(' ');
                if (links.length) {
                    item.links = links;
                }
            }

            if (item?.created_at) {
                item['formatDate'] = (new Date(item?.created_at)).toLocaleDateString('ru', {day: 'numeric', month: 'long'});
            }

            item.time = item?.datetime ? item.datetime : this.$helpers.parseTime(item?.created_at);

            item.menuEdit = false;

            return item;
        },
        leaveChat() {
            this.matrixClient.leave(this.room.roomId, () => {
                bus.$emit('update-group-list');
            });
            this.$emit('leaveRoom', this.chatName);
        },
        startCall() {
            if (this.windowOpen) {
                return;
            }
            this.$api.call.getSipRoomByMatrixId(this.room.roomId).then(res => {
                this.roomSip = res.data?.asterisk_room;
                this.call({matrixChatMembers: this.members, caller:this.user, phone: this.roomSip});

                /*let joinSocket = this.$api.call.join({user_id: this.user.id, room_id: this.roomSip}, (message) => {
                    this.setCallUsers(JSON.parse(message.data));
                    //console.log('!!!users', JSON.parse(message.data));
                    console.log('!!!users', this.callUsers);
                });*/

                this.matrixClient.sendEvent(this.room.roomId, 'dls.call.start', {call: res.data});
            });
              // this.call({phone: '1003', caller:this.user, receiver: this.user}) //, title: this.chatTitle
            // bus.$emit('show-modal', {modal: 'call', data: {room: this.room, title: this.chatTitle, join: true, janusUrl: this.janusUrl}});
        },
        addMembers() {
            bus.$emit('show-modal', {modal: 'members-save', data: this.room});
        },
        loadMembers() {
            try {
                this.members = this.room.getMembers().filter(m => ['join', 'invite'].indexOf(m.membership) != -1).reduce((a, v) => ({ ...a, [v.userId]: v}), {});
            } catch (e) {}
        },
        playMessage(msg) {
            bus.$emit('show-modal', {modal: 'rec-play-message', data: msg});
        },
        sendPanelInfo(change = false) {
            let rightPanel = change ? !this.rightPanel : this.rightPanel;
            this.$emit('infoPanel', rightPanel ? {open: true, room: this.room, members: this.members} : {open: false});
        },
        scrollChat() {
            this.scrollElament.scrollTop = this.scrollElament.scrollHeight - this.scrollHeight + this.scrollElament.scrollTop;
            this.scrollHeight = this.scrollElament.scrollHeight;
            
            if (this.scrollToNew) {
                let newMessage = document.querySelector('.hr-message__new');
                if (newMessage) {
                    this.scrollElament.scrollTop = newMessage.offsetTop - 50;
                    setTimeout(() => {this.scrollToNew = false;}, 1500);
                }

            }
        },
        menuReplace(msg) {
            this.replaceItem = msg;
        },
        menuDelete(msg) {
            this.matrixClient.redactEvent(this.room.roomId, msg.event_id);
        },
        menuEdit(km) {
            this.messageList[km].menuEdit = !this.messageList[km].menuEdit;
            this.$set(this.messageList, km, this.messageList[km]);
        },
        loadUnread() {
            this.matrixClient.scrollback(this.room, 20, () => {
                if (this.fullyRead && !this.room.timeline.findLast(e => e.getId() == this.fullyRead)) {
                    this.loadUnread();
                } else {
                    //this.scrollElament.scrollTop = unread.offsetTop;
                }
            });
        },
        markRead() {
            let newMessage = document.querySelector('.hr-message__new');
            if (newMessage) {
                let visibleMessages = this.$refs.messages.filter(m => m.offsetTop >  this.scrollElament.scrollTop && m.offsetTop <  this.scrollElament.scrollTop +  this.scrollElament.offsetHeight - 50),
                    lastVisibleMessage = visibleMessages[visibleMessages.length - 1];
                if (lastVisibleMessage && !this.scrollToNew && newMessage.offsetTop < lastVisibleMessage.offsetTop) {
                    this.matrixClient.setRoomReadMarkers(this.room.roomId, lastVisibleMessage.id, this.room.timeline.findLast(e => e.getId() == lastVisibleMessage.id));
                    this.fullyRead = lastVisibleMessage.id;
                }
            }
            
        },
        fileMenu(event) {
            if (event.type == 'click' && Array.from(event.target.classList).includes('chat_cart__active_menu__item'))
            {
                let menuIndex = [].indexOf.call(event.target.parentNode.children, event.target);
                switch (menuIndex) {
                    case 1:
                        let src = document.querySelector('.fancybox-slide--complete [src]').src;
                        var a = document.createElement("a");
                        a.href = src;
                        a.download = src;
                        a.target = "_blank";
                        a.click();
                        a.remove();
                    break;
                }
                console.log('!!!fileMenuIndex', menuIndex);
            }
        },
    },
    watch: {
        loading(load) {
            if (!load) {
                for (let item of this.items) {
                    this.messageList.unshift(this.formatMessage(item));
                }
            }
            setTimeout(() => {
                this.currentPage = this.page;
            }, 1000);
        },
        members() {
            this.membersCount = this.room.getInvitedAndJoinedMemberCount();
            this.sendPanelInfo();
        },
        /*notifications() {
            this.callNotification = this.notifications.filter(n => n.type == 'call' && n.model_id == this.room.id).pop();
        },*/
    },
    updated() {
        this.$nextTick(() => {
            this.scrollChat();
        });
    },
}
</script>
