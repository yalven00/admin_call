<template>
    <div>
        <!--https://fonts.google.com/icons?icon.query=person-->
        <!--https://materialdesignicons.com/icon/dots-vertical-->
        <!--<button :disabled="stream">Start</button>
        <button :disabled="!stream">Stop</button>
        <video autoplay :srcObject.prop="stream" v-if="stream"></video>
        <div v-if="!stream">No video</div>-->
        <div v-if="status">Status: {{ status }}</div>
        <div v-if="error">{{ error }}</div>
        <hr>
        <input v-model="callPhone" placeholder="79999999999" 
            maxlength="11"
            minlength="11"
            :class="{'notvalid': failedValidation.phone, 'valid': failedValidation.phone===false}"
            @input="checkPhone"
        ><button :disabled="!handset" :class="handset" @click="sipDoCall"><v-icon>phone</v-icon></button>
        <hr>
        Список вызовов:
        <ul>
            <li v-for="call in sip.incomingCalls" :key="call.number" style="list-style-type: none;">
                {{ call.number }}
                <button @click="sipAnswer(call)" class="green"><v-icon>phone</v-icon></button>
                <!--<button @click="sipHangup(call)" class="red"><v-icon>phone</v-icon></button>-->
            </li>
        </ul>
        <hr>
        <button @click="arRegister"><v-icon>headset_mic</v-icon> аудиочат</button>
        <button @click="vrRegister"><v-icon>videocam</v-icon> видеочат</button>
        <button @click="vrLeave"><v-icon>videocam</v-icon> отключиться</button>
        <v-container class="grey lighten-5">
            <v-row no-gutters>
                <v-col v-for="trackId in videoroom.localTracksList" :key="trackId" cols="12" sm="4">
                    <audio v-if="videoroom.onlyAudio" :id="'myvideo' + trackId" width=100% autoplay playsinline muted="muted"/>
                    <video v-else :id="'myvideo' + trackId" width=100% autoplay playsinline muted="muted"/>
                </v-col>
                <v-col v-for="trackId in videoroom.remoteTracksList" :key="trackId" cols="12" sm="4">
                    <audio v-if="videoroom.onlyAudio" :id="'remotevideo' + trackId" width=100% autoplay playsinline/>
                    <video v-else :id="'remotevideo' + trackId" width=100% autoplay playsinline/>
                </v-col>
            </v-row>
        </v-container>
        <div class="container" id="room">
            <div class="row">
                <div class="col-md-4">
                    <div class="panel panel-default">
                        <div class="panel-heading">
                            <h3 class="panel-title">Participants <span class="label label-info" id="participant"></span></h3>
                        </div>
                        <div class="panel-body">
                            <ul id="list" class="list-group">
                                <li v-for="username in textroom.participantsList" :key="username" class="list-group-item" style="cursor: pointer;">{{ textroom.participants[username] }}</li>
                            </ul>
                        </div>
                    </div>
                </div>
                <div class="col-md-8">
                    <div class="panel panel-default" v-if="textroom.rooms['public']">
                        <div class="panel-heading">
                            <h3 class="panel-title">Public Chatroom</h3>
                        </div>
                        <div class="panel-body relative" style="overflow-x: auto; height: 257px;" id="chatroom_public">
                            <p v-for="( msg, km ) in textroom.rooms['public'].messages" :key="km" :style="'color:' + msg.color">[{{ msg.datetime }}] <span v-html="msg.message"></span></p>
                        </div>
                        <div class="panel-footer">
                            <div class="input-group margin-bottom-sm">
                                <span class="input-group-addon"><i class="fa fa-cloud-upload fa-fw"></i></span>
                                <input class="form-control" type="text" placeholder="Write a chatroom message" autocomplete="off" v-model="textroom.participantsDatasend['public']" v-on:keyup.enter="trSendMsg('public')"> <button @click="trSendMsg('public')"><v-icon>send</v-icon></button>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-6" v-for="username in textroom.participantsList" :key="username">
                    <div class="panel panel-default">
                        <div class="panel-heading">
                            <h3 class="panel-title">Private with {{ textroom.participants[username] }}</h3>
                        </div>
                        <div class="panel-body relative" style="overflow-x: auto; height: 257px;" :id="'chatroom_' + trGetRoomName(username)"  v-if="textroom.rooms[trGetRoomName(username)]">
                            <p v-for="( msg, km ) in textroom.rooms[trGetRoomName(username)].messages" :key="km" :style="'color:' + msg.color">[{{ msg.datetime }}] <span v-html="msg.message"></span></p>
                        </div>
                        <div class="panel-footer">
                            <div class="input-group margin-bottom-sm">
                                <span class="input-group-addon"><i class="fa fa-cloud-upload fa-fw"></i></span>
                                <input class="form-control" type="text" placeholder="Write a private message" autocomplete="off" v-model="textroom.participantsDatasend[trGetRoomName(username)]" v-on:keyup.enter="trSendMsg(trGetRoomName(username))"> <button @click="trSendMsg(trGetRoomName(username))"><v-icon>send</v-icon></button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</template>

<script>
    import Sip from './Sip.js';
    import Videoroom from './Videoroom.js';
    import Textroom from './Textroom.js';
    import { Janus } from 'janus-gateway';
    //const JANUS_URL = 'https://112-24.ru:8189/janus';
    const JANUS_URL = [
        "wss://112-24.ru:8989",
        "/janus"
    ];
    export default {
        data: () => ({
            janus: null,
            stream: null,
            error: null,
            status: null,
            streamList: {
                selected: null,
                options: []
            }
        }),
        mixins: [Sip, Videoroom, Textroom],
        mounted() {
            Janus.init({
                debug: "all",
                dependencies: Janus.useDefaultDependencies(),
                callback: () => {
                    this.connect(JANUS_URL)
                }
            })
        },
        methods: {
            connect(server) {
                this.janus = new Janus({
                    server,
                    success: () => {
                        this.sipAttachPlugin()
                        this.vrAttachPlugin()
                        this.trAttachPlugin()
                    },
                    error: (error) => {
                        this.onError('Failed to connect to janus server', error)
                    },
                    destroyed: () => {
                        window.location.reload()
                    }
                })
            },
            onError(message, error='') {
                Janus.error(message, error)
                this.error = message + error
            },
            onStatus(message, error='') {
                this.status = message + error
            },
            escapeXmlTags(value) {
                if (value) {
                    var escapedValue = value.replace(new RegExp('<', 'g'), '&lt');
                    escapedValue = escapedValue.replace(new RegExp('>', 'g'), '&gt');
                    return escapedValue;
                }
            },
            getDateString(jsonDate) {
                var when = new Date();
                if(jsonDate) {
                    when = new Date(Date.parse(jsonDate));
                }
                var dateString =
                        ("0" + when.getUTCHours()).slice(-2) + ":" +
                        ("0" + when.getUTCMinutes()).slice(-2) + ":" +
                        ("0" + when.getUTCSeconds()).slice(-2);
                return dateString;
            },
        },
    }
</script>