<template>
    <div class="block-box">
        <form action="" class="send-message" @submit="$helpers.noSubmit">
            <div class="chat_cart__message-forward" v-if="replaceItem">
                <button class="btn__not-bg close-forward" @mouseup="$emit('clearReplace')"><i class="icon-times"></i></button>
                <div class="chat_cart chat_cart__message">
                    <div class="chat_cart__avatar__description">
                        <div class="chat_cart__avatar__name"><i class="icon-pen icon-forward"></i> редактирование... </div>
                        <div class="chat_cart__avatar__message">{{replaceItem.message}}</div>
                    </div>
                </div>
            </div>
            <div class="chat_cart__galery" v-if="galeryList && galeryList.length">
                <file v-for="(file, fileKey) in galeryList" :key="`${file.format}_${fileKey}`" @fileAction="fileAction" :file=file />
            </div>
            <div class="chat_cart__file-list" v-if="fileList && fileList.length">
                <file v-for="(file, fileKey) in fileList" :key="`${file.format}_${fileKey}`" @fileAction="fileAction" :file=file />
            </div>
            <div class="send-message__write-audio" v-show="recordType=='audio'"><i class="icon-ellipse"></i><audio :ref="ref" autoplay muted controls v-show="false" /><div class="send-message__write-audio-time">{{ currentTime }}</div></div>
            <div v-show="recordType!='audio'" class="send-message__textareaElement inpt" placeholder="Введите текст сообщения..." contenteditable="" ref="datasend" v-on:keyup.enter="sendMsg"></div>
            <div class="send-message__btn-area">
                <v-menu :close-on-content-click="false">
                    <template v-slot:activator="{ on, attrs }">
                        <button class="btn__not-bg tooltipe-hover" v-bind="attrs" v-on="on"><v-icon>mood</v-icon></button>
                    </template>
                    <v-emoji-picker
                        labelSearch="Поиск"
                        lang="ru-RU"
                        @select="onSelectEmoji"
                    />
                </v-menu>
                <label class="btn__not-bg btn__add-file tooltipe-hover"><i class="icon-paperclip"></i><input type="file" ref="files" @change="fileUpload()" v-show="false" multiple /><span class="tooltipe">Прикрепить файл</span></label>
                <button class="btn__not-bg btn__write-video tooltipe-hover" :class="{'btn__write-video__active': recordType=='video'}" @click="startRec()" :disabled="recordType=='audio'"><i class="icon-video"></i><span class="tooltipe">Записать видео</span></button>
                <button class="btn__not-bg btn__write-audio tooltipe-hover" :class="{'btn__write-audio__active': recordType=='audio'}" @click="startRec(true)" :disabled="recordType=='video'"><i class="icon-microphone"></i><span class="tooltipe">Записать аудио</span></button>
                <button class="btn__not-bg btn__send-message" @click="sendMsg"><i class="icon-message"></i></button>
            </div>
        </form>
        
    </div>
</template>

<script>
import { mapGetters, mapState, mapActions } from 'vuex'
import RecordMessage from '../RecordMessage.js';
export default {
    props: ['room', 'replaceItem'],
    mixins: [RecordMessage],
    data: () => ({
        videocam: 'videocam',
        videocamColor: '',

        mic: 'mic',
        micColor: '',

        hideLocalVideo: true,
        recordType: null,
        recordingId: '',
        loadedRecords: {},
        files: [],
        records: [],
        load: false,
        printing: false,
        galeryList: [],
        fileList: [],
        galeryPreview: [],
        onlyAudio: true,
    }),
    components: {
        'file': require('@/components/files/File.vue').default,
    },
    computed: {
        ...mapGetters({
            matrixClient: 'matrixClient',
        }),
    },
    mounted() {
        let that = this;
        bus.$on('joinCall', data => {
            if (data.first) {
                that.$emit('joinCall', data);
            }
        });
        bus.$on('onRecordMessage', record => {
            this.records.push(record);
            this.recordType = null;
        });
        this.$on('onRecordMessage', record => {
            this.records.push(record);
            this.recordType = null;
        });
    },
    beforeDestroy(){
        bus.$off('joinCall');
        bus.$off('onRecordMessage');
    },
    methods: {
        sendMsg() {
            let that = this;
            if (this.files.length || this.records.length) {
                var files = [];
                var loadAnswers = 0;
                var waitAnswers = that.files.length + that.records.length;
                that.load = true;
                for (let fType of ['files', 'records']) {
                    for (let fKey in this[fType]) {
                        this[fType][fKey].load = true;
                        this.$set(this[fType], fKey, this[fType][fKey]);
                        this.matrixClient.uploadContent(this[fType][fKey]).then((url) => {
                            loadAnswers++;
                            that[fType][fKey].url = url;
                            if (fType == 'records') {
                                that[fType][fKey].record = true;
                            }
                            files.push(that[fType][fKey]);
                            that[fType][fKey].load = false;
                            that.$set(that[fType], fKey, that[fType][fKey]);
                            if (loadAnswers == that[fType].length) {
                                that.$emit('sendMsg', Object.assign({message: this.$refs.datasend.innerText}, (files.length ? {files} : {})));
                                this.$refs.datasend.innerText = '';
                                that[fType] = [];
                                that.load = false;
                            }
                        }).catch(() => {
                                loadAnswers++;
                                that[fType][fKey].load = false;
                                that.$set(that[fType], fKey, that[fType][fKey]);
                                if (loadAnswers == that[fType].length) {
                                    that.$emit('sendMsg', Object.assign({message: this.$refs.datasend.innerText}, (files.length ? {files} : {})));
                                    this.$refs.datasend.innerText = '';
                                    that[fType] = [];
                                    that.load = false;
                                }
                            });
                    }
                }
            } else {
                that.$emit('sendMsg', {message: this.$refs.datasend.innerText});
                this.$refs.datasend.innerText = '';
            }
        },
        startRec(onlyAudio = false) {
            if (this.recordType == 'audio') {
                this.stop();
            }
            this.recordType = !!this.recordType ? null : (onlyAudio ? 'audio' : 'video');
            if (this.recordType == 'video') {
                bus.$emit('show-modal', {modal: 'record-message', data: {onlyAudio}});
            } else if (this.recordType == 'audio') {
                this.record();
            }
        },
        fileUpload() {
            for (let fKey in Array.from(this.$refs.files.files)) {
                this.files.push(this.$refs.files.files[fKey]);
            }
        },
        fileUncheck(file) {
            if (file.from == 'records') {
                this.records.splice(file.id, 1);
            } else {
                this.files.splice(file.id, 1);
            }
        },
        recordUncheck(fKey) {
            this.records.splice(fKey, 1);
        },
        print() {
            if (!this.printing) {
                this.$emit('print');
                this.printing = setTimeout(() => {
                    clearTimeout(this.printing);
                    this.printing = false;
                }, 2000);
            }
        },
        addFileList(file) {
            file.src = URL.createObjectURL(file);
            let mime = file.type.split('/');
            file.format = mime[0];
            file.extension = mime[1];
            if (file.extension.length > 4) {
                file.extension = file.name.split('.').slice(-1)[0];
            }
            file.title = file.from == 'records' ? (file.format != 'video' ? 'Голосовое' : 'Видео') + ' сообщение' : file.name;
            if (['image', 'video'].indexOf(file.format) != -1) {
                this.galeryList.push(file);
            } else {
                this.fileList.push(file);
            }
        },
        updateFileList() {
            // console.log('!!!', this.records);
            this.galeryList = [];
            this.fileList = [];
            this.files.forEach((file, kf) => {
                file.from = 'files';
                file.id = kf;
                this.addFileList(file);
            });
            this.records.forEach((file, kf) => {
                file.from = 'records';
                file.id = kf;
                this.addFileList(file);
            });
        },
        fileAction(e) {
            this[e.action](e.data);
        },
        onSelectEmoji(emoji) {
            this.$refs.datasend.innerText += emoji.data;
        },
    },
    watch: {
        replaceItem() {
            this.$refs.datasend.innerText = this.replaceItem ? this.replaceItem.message : '';
        },
        files() {
            this.updateFileList();
        },
        records() {
            this.updateFileList();
        },
    },
}
</script>
