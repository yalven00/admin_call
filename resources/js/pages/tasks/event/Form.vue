<template>
    <div class="content-all-area content-all-area__column ">
        <div class="task-list-block">

            <InfoLine
                v-show="isShowSaveBtn"
                @close-form-modal="closeModal"
                @save-event-click="saveEvent"
            />

            <div class="task-card-info__tool-area">
                <div class="task-card-info__tool">

                    <div class="task-card-info__main">
                        <div class="task-card-info__name task-card-info__name__edit">
                            <div class="task-card-info__name-text">

                                <v-tooltip bottom color="error">
                                    <template v-slot:activator="{ on, attrs }">
                                        <v-text-field
                                            v-model="titleModel"
                                            placeholder="Введите название события"
                                            class="date-input input-no-border input-title"
                                            hide-details
                                            v-bind="attrs"
                                            v-on="on"
                                        ></v-text-field>
                                    </template>
                                    <span>Введите название события</span>
                                </v-tooltip>
                            </div>

                            <div class="task-card-info__name-description">
                                <v-textarea
                                    v-model="descriptionModel"
                                    auto-grow
                                    rows="1"
                                    class="date-input input-no-border"
                                    hide-details
                                    placeholder="Введите описание события. Для начала редактирования нажмите на этот текст"
                                ></v-textarea>
                            </div>
                        </div>
                        <div class="task-card-info__tool-item-name">
                            <div class="task-card-info__tool-item-name-left">
                                <i class="icon-location icon-label"></i>
                                <span class="name-text">Место проведения</span>
                                <button class="btn-round"><i class="icon-plus"></i></button>
                            </div>
                        </div>

                        <div class="task-card-info__tool-item-area">
                            <div class="event-location">
                                <v-text-field
                                    placeholder="Введите место проведения"
                                    class="date-input input-border"
                                    hide-details
                                ></v-text-field>
                            </div>
                        </div>

                        <div class="task-card-info__tool-item-name">
                            <div class="task-card-info__tool-item-name-left">
                                <i class="icon-link-h icon-label"></i>
                                <span class="name-text">Связано с задачей</span>
                                <button class="btn-round"><i class="icon-plus"></i></button>
                            </div>
                        </div>


                        <div class="task-card-info__tool-item-name add-file">
                            <div class="task-card-info__tool-item-name-left">
                                <i class="icon-paperclip icon-label"></i>
                                <span class="name-text">Файлы</span>
                                <button class="btn-round tooltipe-hover">
                                    <i class="icon-plus"></i>
                                    <span class="tooltipe">Добавить файл</span>
                                </button>
                                <button class="btn-round add-file-doc tooltipe-hover">
                                    <i class="icon-file-check"></i>
                                    <span class="tooltipe">Добавить файл из DOC</span>
                                </button>
                            </div>
                            <div class="task-card-info__tool-item-name-right">
                                <div class="text-info-file">Выберите источник файла, или перетащите его сюда</div>
                            </div>
                        </div>

                    </div>
                    <div class="task-card-info__more-event">
                        <div class="task-card-info__tool-item-name">
                            <div class="task-card-info__tool-item-name-left">
                                <i class="icon-icon-user icon-label"></i>
                                <span class="name-text">Организатор</span>
                                <button class="btn-round"><i class="icon-plus"></i></button>
                            </div>
                        </div>

                        <div class="task-card-info__tool-item-name">
                            <div class="task-card-info__tool-item-name-left">
                                <i class="icon-calendar icon-label"></i>
                                <span class="name-text">Занятость участников</span>
                                <button class="btn-round"><i class="icon-plus"></i></button>
                            </div>
                        </div>

                        <div class="task-card-info__tool-item-name">
                            <div class="task-card-info__tool-item-name-left">
                                <i class="icon-users-alt icon-label"></i>
                                <span class="name-text">Участники</span>
                                <button class="btn-round"><i class="icon-plus"></i></button>
                            </div>
                        </div>
                    </div>
                </div>

                <ContentInfo/>
            </div>
        </div>
    </div>
</template>

<script>

import {mapActions, mapGetters} from "vuex";
import ContentInfo from "./ContentInfo";
import InfoLine from "./InfoLine";

export default {
    name: "event-form",
    components: {
        ContentInfo,
        InfoLine,
    },
    props: {
    },
    mounted() {
    },
    computed: {
        ...mapGetters({
            eventDetail: 'task/eventDetailResult',
        }),
    },
    data() {
        return {
            isShowSaveBtn: true,
            valid: false,
            titleModel: '',
            descriptionModel: '',
        };
    },
    methods: {
        ...mapActions({
            updateEvent: 'task/updateEvent',
            createEvent: 'task/createEvent',
            setEventDetail: 'task/setEventDetail',
        }),
        closeModal() {
            this.$emit('close-form-modal');
        },
        copyObject(o) {
            return JSON.parse(JSON.stringify(o)); // todo move to helpers
        },
        async saveEvent() {
            await this.setEventDetail({
                ...this.eventDetail, ...{
                    isEditMode: false,
                }
            });

            if (this.eventDetail && this.eventDetail.id) {
                let event = this.copyObject({
                    ...{
                        eventId: this.eventDetail.id,
                    }, ...this.eventDetail
                });

                await this.updateEvent(event);
            } else if(this.eventDetail) {
                let event = this.copyObject(this.eventDetail);
                await this.createEvent(event);
            }

            // this.closeModal();
        },
    },
};
</script>

<style scoped>

</style>
