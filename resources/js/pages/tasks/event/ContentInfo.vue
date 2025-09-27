<template>
    <div class="content-info">
        <div class="btn-detail-row">
            <div class="btn-detail-row-item  btn-detail"
                 @click="isShowDetail = !isShowDetail; isShowComment = !isShowComment"
                 v-bind:class="{'btn-detail-row-item__active': isShowDetail }">Детали
            </div>
            <div class="btn-detail-row-item btn-comment"
                 @click="isShowDetail = !isShowDetail; isShowComment = !isShowComment"
                 v-bind:class="{'btn-detail-row-item__active': isShowComment }">Комментарии
            </div>
        </div>

        <div class="detail-task-area" v-if="isShowDetail">
            <div class="type-event-area">
                <div class="detail-task__title">Тип мероприятия</div>

                <div class="wrapper-block btn-type-event-row">
                    <div class="btn-type-event online-type-label active">Онлайн</div>
                    <div class="btn-type-event offline-type-label ">Оффлайн</div>
                </div>
            </div>

            <div class="detail-task__date">
                <v-switch
                    v-model="switch1"
                    inset
                    label="Весь день"
                    class="switcher-component"
                    hide-details
                ></v-switch>

                <div class="detail-task__title">Дата</div>

                <v-menu
                    ref="menu1"
                    v-model="menu1"
                    :close-on-content-click="false"
                    transition="scale-transition"
                    offset-y
                    max-width="290px"
                    min-width="auto"
                >
                    <template v-slot:activator="{ on, attrs }">
                        <v-text-field
                            v-model="date"
                            prepend-inner-icon="icon-calendar"
                            readonly
                            v-bind="attrs"
                            v-on="on"
                            hide-details
                            append-icon="icon-angle-down"
                            class="date-input"
                        ></v-text-field>
                    </template>
                    <v-date-picker
                        v-model="date"
                        no-title
                        @input="menu1 = false"
                    ></v-date-picker>
                </v-menu>

                <div class="detail-task__title">Время</div>

                <!--                                пример использовать этот https://phoenixwong.github.io/vue2-timepicker/-->
                <!--                                <vue-timepicker fixed-dropdown-button hide-clear-button>-->
                <!--                                    <template v-slot:dropdownButton>-->
                <!--                                        <img src="$YOUR_BUTTON_IMAGE_SRC" />-->
                <!--                                    </template>-->
                <!--                                </vue-timepicker>-->
                <div class="detail-task__time-row">

                    <vue-timepicker
                        fixed-dropdown-button
                        hide-clear-button
                        :minute-interval="5"
                        format="HH:mm"
                    />

                    <span v-if="false" class="vue__time-picker time-picker">
                        <input type="text" placeholder="HH:mm"
                               tabindex="0" readonly="readonly"
                               autocomplete="off"
                               class="display-time is-empty"
                               value="09:30">
                        <div tabindex="-1" class="controls"><!---->
                            <span tabindex="-1" class="dropdown-btn has-custom-btn">
                                <i class="icon-angle-down"></i>
                            </span>
                        </div>
                    </span>

                    <div class="interval-time-icon">
                        <i class="icon-priority_standart"></i>
                    </div>

                    <vue-timepicker
                        fixed-dropdown-button
                        hide-clear-button
                        :minute-interval="5"
                        format="HH:mm"/>

                    <span v-if="false" class="vue__time-picker time-picker">
                        <input type="text" placeholder="HH:mm"
                               tabindex="0" readonly="readonly"
                               autocomplete="off"
                               class="display-time is-empty"
                               value="10:00">
                        <div tabindex="-1" class="controls"><!---->
                            <span tabindex="-1" class="dropdown-btn has-custom-btn">
                                <i class="icon-angle-down"></i>
                            </span>
                        </div>
                    </span>
                </div>

                <div class="repeat-event-area">
                    <v-switch
                        v-model="switch2"
                        inset
                        :label="'Повторять'"
                        class="switcher-component"
                        hide-details
                    ></v-switch>

                    <div class="btn-active-menu" v-if="switch2" v-bind:class="{'active':repeatN}">
                        <div class="btn-type-task" @click="repeatN = !repeatN">еженедневно <i
                            class="icon-angle-down"></i>
                        </div>
                        <ul class="chat_cart__active_menu" v-if="repeatN">
                            <li class="chat_cart__active_menu__item">ежедневно</li>
                            <li class="chat_cart__active_menu__item">еженедельно</li>
                            <li class="chat_cart__active_menu__item">ежемесячно</li>
                        </ul>
                    </div>

                </div>

                <div class="checkbox-day checkbox-list">
                    <v-checkbox
                        on-icon="icon-active-yes"
                        off-icon="icon-stop-video"
                        hide-details
                    >
                        <template v-slot:label>
                            Пн
                        </template>
                    </v-checkbox>
                    <v-checkbox
                        on-icon="icon-active-yes"
                        off-icon="icon-stop-video"
                        hide-details
                    >
                        <template v-slot:label>
                            Вт
                        </template>
                    </v-checkbox>
                    <v-checkbox
                        on-icon="icon-active-yes"
                        off-icon="icon-stop-video"
                        hide-details
                    >
                        <template v-slot:label>
                            Ср
                        </template>
                    </v-checkbox>
                    <v-checkbox
                        on-icon="icon-active-yes"
                        off-icon="icon-stop-video"
                        hide-details
                    >
                        <template v-slot:label>
                            Чт
                        </template>
                    </v-checkbox>
                    <v-checkbox
                        on-icon="icon-active-yes"
                        off-icon="icon-stop-video"
                        hide-details
                    >
                        <template v-slot:label>
                            Пт
                        </template>
                    </v-checkbox>
                    <v-checkbox
                        on-icon="icon-active-yes"
                        off-icon="icon-stop-video"
                        hide-details
                    >
                        <template v-slot:label>
                            Сб
                        </template>
                    </v-checkbox>
                    <v-checkbox
                        on-icon="icon-active-yes"
                        off-icon="icon-stop-video"
                        hide-details
                    >
                        <template v-slot:label>
                            Вс
                        </template>
                    </v-checkbox>
                </div>

            </div>

            <div class="detail-task__date">
                <div class="detail-task__title">Уведомления</div>
                <div class="wrapper-block btn-active-menu area-input-long">
                    <v-autocomplete
                        :items="notification"
                        value="за 15 минут"
                        hide-details
                        class="date-input date-input-number"
                        :append-icon="'icon-angle-down'"
                        attach=".area-input-long"
                    ></v-autocomplete>
                </div>
            </div>

            <div class="detail-task__date">
                <v-switch
                    v-model="switch3"
                    inset
                    :label="'Участники могут приглашать других'"
                    class="switcher-component"
                    hide-details
                ></v-switch>
            </div>
        </div>

        <EventComments
            v-if="isShowComment"
            :comments="comments"
        />
    </div>
</template>

<script>

import {mapActions, mapGetters} from "vuex";
import UsersListGroup from "@/components/users/UsersListGroup";
import ChatAvatar from "@/components/chat/ChatAvatar.vue";
import EventComments from "@/pages/tasks/components/comments/Comments";
import VueTimepicker from 'vue2-timepicker/src/vue-timepicker.vue';

export default {
    name: "event-content-info",
    components: {
        EventComments,
        UsersListGroup,
        ChatAvatar,
        VueTimepicker,
    },
    data() {
        return {
            isShowDetail: true,
            isShowComment: false,
            date: (new Date(Date.now() - (new Date()).getTimezoneOffset() * 60000)).toISOString().substr(0, 10),
            switch1: false,
            switch2: false,
            switch3: true,
            notification: ['за 15 минут', 'за 30 минут', 'за 1 час'],
            menu1: false,
            menu2: false,
            repeatN: false,

            // dateFormatted: this.formatDate((new Date(Date.now() - (new Date()).getTimezoneOffset() * 60000)).toISOString().substr(0, 10)),

            //
            // finishSprint: false,
            // workSprint: false,
            // queueSprint: false,
            // addiction: false,
            // numberValue: 7,
            // tabHistory1: false,
            // tabHistory2: false,
            // tabHistory3: false,
            // ierarhList: false,
            // showFilter: false,
            // typeComment: false,
            // queueSprint1: false,
            // workSprint1: false,
            // showMore: false,

            // employment: false,
            //
            // itemSelect: ['1 неделя', '2 недели', '4 недели', 'Пользовательская'],
            //
            //
            // selectExecutorsMenu: false,
            // selectObserversMenu: false,
            // selectResponsibleMenu: false,
            //
            // expiredAtMenu: false,
            // startAtMenu: false,
            //
            // expiredAtModel: null,
            // startAtModel: null,
            // durationModel: 1,
            // storyPointsModel: 1,
        };
    },
    computed: {
        ...mapGetters({
            eventDetail: 'task/eventDetailResult',
        }),

        comments: {
            get() {
                return this.eventDetail ? this.eventDetail.comments : [];
            },
        },
        startAt: {
            get() {
                return this.eventDetail ? this.eventDetail.start_at : '';
            },
            set(value) {
                this.eventDetail.start_at = value;
            }
        },
        expiredAt: {
            get() {
                return this.eventDetail ? this.eventDetail.expired_at : '';
            },
            set(value) {
                this.eventDetail.expire_at = value;
            }
        },
    },
    props: {},
    methods: {
        ...mapActions({
            setEventDetail: 'task/setEventDetail',
        }),
        setStatus: function (status) {
            this.setEventDetail({
                ...this.eventDetail, ...{
                    status: status,
                    isEditMode: true,
                }
            });
        },
        setPriority: function (priority) {
            this.setEventDetail({
                ...this.eventDetail, ...{
                    priority: priority,
                    isEditMode: true,
                }
            });
        },
        setExecutors: function (data) {
            let members = this.eventDetail?.members || {};
            this.setEventDetail({
                ...this.eventDetail, ...{
                    members: {
                        ...members, ...{
                            executors: data
                            // executors: data.map(item => item.id)
                        }
                    },
                    isEditMode: true,
                }
            });

            this.selectExecutorsMenu = false;
        },
        setResponsible: function (data) {
            let members = this.eventDetail?.members || {};
            this.setEventDetail({
                ...this.eventDetail, ...{
                    members: {
                        ...members, ...{
                            responsible: data
                            // responsible: data.map(item => item.id)
                        }
                    },
                    isEditMode: true,
                }
            });
            this.selectResponsibleMenu = false;
        },
        setObservers: function (data) {
            let members = this.eventDetail?.members || {};
            this.setEventDetail({
                ...this.eventDetail, ...{
                    members: {
                        ...members, ...{
                            // observers: data.map(item => item.id)
                            observers: data
                        }
                    },
                    isEditMode: true,
                }
            });
            this.selectObserversMenu = false;
        },
        setStartAt: function () {
            this.setEventDetail({
                ...this.eventDetail, ...{
                    start_at: this.startAtModel,
                    isEditMode: true,
                }
            });
        },
        setDuration: function () {
            this.setEventDetail({
                ...this.eventDetail, ...{
                    duration: this.durationModel,
                    isEditMode: true,
                }
            });
        },
        setStoryPoints: function () {
            this.setEventDetail({
                ...this.eventDetail, ...{
                    story_points: this.storyPointsModel,
                    isEditMode: true,
                }
            });
        },
        setExpiredAt: function () {
            this.setEventDetail({
                ...this.eventDetail, ...{
                    expired_at: this.expiredAtModel,
                    isEditMode: true,
                }
            });
        },
        weekDay(date) { // todo to helper
            return new Date(date).toLocaleString('ru-RU', {weekday: 'short'});
        },
    },
    watch: {
        eventDetail: function () {
            this.durationModel = this.duration;
            this.startAtModel = this.startAt;
            this.expiredAtModel = this.expiredAt;
            this.storyPointsModel = this.storyPoints;
        },
    }
};
</script>

<style scoped>

</style>
