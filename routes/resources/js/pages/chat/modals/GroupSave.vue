<template>
    <form action="" class="form-user" @submit="$helpers.noSubmit" v-if="success">
        <div class="form-user__title">
            <div class="close-btn btn__not-bg" @click="close()"><i class="icon-times"></i></div>
            <div class="text_online__bold" v-if="!modalData">Группа успешно создана</div>
            <div class="text_online__bold" v-else>Группа успешно изменена</div>
        </div>
    </form>
    <form action="" class="form-user" @submit="$helpers.noSubmit" v-else>
        <div class="form-user__title">
            <h2 v-if="!modalData">Добавление группы</h2>
            <h2 v-else>Переименование группы</h2>
        </div>
        <div class="form-user__content">
            <div class="text_online__bold">
                Название
            </div>
            <input v-model="datasend" class="inpt" placeholder="Название группы..." v-on:keyup.enter="save">
            <div class="btn-row-form">
                <button type="submit" class="btn btn__blue btn__blue-inline" @click="save">Сохранить</button>
                <button class="btn-border" @click="close()">Отмена</button>
            </div>
        </div>
    </form>
</template>

<script>
import { mapGetters, mapActions } from 'vuex';
export default {
    props: ['modalData'],
    data: () => ({
        success: false,
        datasend: '',
    }),
    mounted() {
        if (this.modalData) {
            this.datasend = this.modalData.name;
        }
    },
    methods: {
        close() {
            bus.$emit('hide-modal');
        },
        save() {
            let that = this;
            let ROOM_CRYPTO_CONFIG = { algorithm: 'm.megolm.v1.aes-sha2' };
            if (!this.modalData) {
                this.matrixClient.createRoom({name: that.datasend, visibility: this.matrixClient.crypto ? 'private' : 'public'}).then(response => {
                    that.success = true;
                    bus.$emit('update-group-list');
                    bus.$emit('show-modal', {modal: 'members-save', data: this.matrixClient.getRoom(response.room_id)});
                    if (this.matrixClient.crypto) {
                        this.matrixClient.sendStateEvent(
                            response.room_id, 'm.room.encryption', ROOM_CRYPTO_CONFIG,
                        );
                        this.matrixClient.setRoomEncryption(
                            response.room_id, ROOM_CRYPTO_CONFIG,
                        );
                    }
                });
            } else {
                this.matrixClient.setRoomName(this.modalData.roomId, that.datasend).then(response => {
                    that.success = true;
                    bus.$emit('update-group-list');
                });
            }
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