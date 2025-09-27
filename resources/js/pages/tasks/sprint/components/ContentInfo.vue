<template>
    <div class="content-info">
        <div class="btn-detail-row">
            <div class="btn-detail-row-item  btn-detail"
                 @click="isShowDetailSprint = !isShowDetailSprint; isShowCommentSprint = !isShowCommentSprint"
                 v-bind:class="{ 'btn-detail-row-item__active': isShowDetailSprint }">Детали
            </div>
            <div class="btn-detail-row-item btn-comment"
                 @click="isShowDetailSprint = !isShowDetailSprint; isShowCommentSprint = !isShowCommentSprint"
                 v-bind:class="{ 'btn-detail-row-item__active': isShowCommentSprint }">Комментарии
            </div>
        </div>
        <div class="detail-task-area" v-if="isShowDetailSprint">
            <div class="detail-task__date border-bottom ">

                <div class="detail-task__title">Дата начала</div>

                <v-menu
                    v-model="startAtMenu"
                    :close-on-content-click="false"
                    transition="scale-transition"
                    offset-y
                    max-width="290px"
                    min-width="auto"
                >
                    <template v-slot:activator="{ on, attrs }">
                        <v-text-field
                            v-model="startAtModel"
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
                        class="v-application v-picker v-card v-picker--date theme--light"
                        v-model="startAtModel"
                        no-title
                        @input="startAtMenu = false"
                        @change="() => setStartAt()"
                        :weekday-format="weekDay"
                        locale="ru-ru"
                    ></v-date-picker>
                </v-menu>

                <div class="detail-task__title">Длительность</div>
                <div class="wrapper-block btn-active-menu area-input-long">
                    <v-autocomplete
                        v-model="durationModel"
                        :items="durationList"
                        item-text="name"
                        item-value="id"
                        hide-details
                        class="date-input date-input-number"
                        :append-icon="'icon-angle-down'"
                        attach=".area-input-long"
                        @change="() => setDuration()"
                    ></v-autocomplete>
                </div>

                <div class="detail-task__title">Дата окончания</div>

                <v-menu
                    v-model="expiredAtMenu"
                    :close-on-content-click="false"
                    transition="scale-transition"
                    offset-y
                    max-width="290px"
                    min-width="auto"
                >
                    <template v-slot:activator="{ on, attrs }">
                        <v-text-field
                            v-model="expiredAtModel"
                            prepend-inner-icon="icon-calendar"
                            readonly
                            v-bind="attrs"
                            v-on="on"
                            hide-details
                            :append-icon="'icon-angle-down'"
                            class="date-input"
                        ></v-text-field>
                    </template>
                    <v-date-picker
                        v-model="expiredAtModel"
                        no-title
                        @input="expiredAtMenu = false"
                        @change="() => setExpiredAt()"
                    ></v-date-picker>
                </v-menu>
            </div>

            <div class="detail-task__users">
                <div v-if="user">
                    <div class="detail-task__title">Автор</div>
                    <div class="detail-task__users__autor">

                        <div class="chat_cart__avatar">
                            <chat-avatar :user="user"/>
                        </div>

                        <div class="chat_cart__avatar__name">
                            <span class="chat_cart__name">{{ user.name_surname }}</span>
                        </div>

                    </div>
                </div>

                <div v-if="executorsList" class="detail-task__title">Исполнители</div>

                <div class="detail-task__users__autor">
                    <chat-avatar :user="user" :key="index" v-for="(user, index) in executorsList"/>
                </div>

                <div v-if="responsibleList" class="detail-task__title">Ответственные</div>

                <div class="detail-task__users__autor">
                    <chat-avatar :user="user" :key="index" v-for="(user, index) in responsibleList"/>
                </div>

                <div v-if="observersList" class="detail-task__title">Наблюдатели
                    <button class="btn-round" v-if="false">
                        <i class="icon-plus"></i>
                    </button>
                </div>

                <div class="detail-task__users__autor">
                    <chat-avatar :user="user" :key="index" v-for="(user, index) in observersList"/>
                </div>
            </div>

        </div>
        <SprintComments
            v-if="isShowCommentSprint"
            :comments="comments"
        />
    </div>
</template>

<script>
import {
    SPRINT_DURATIONS_LIST,
} from "@/store/modules/task/consts";
import {mapActions, mapGetters} from "vuex";
import UsersListGroup from "@/components/users/UsersListGroup";
import ChatAvatar from "@/components/chat/ChatAvatar.vue";
import moment from 'moment';
import SprintComments from "@/pages/tasks/components/comments/Comments";

export default {
    name: "content-info",
    components: {
        SprintComments,
        UsersListGroup,
        ChatAvatar
    },
    data() {
        return {
            isShowDetailSprint: true,
            isShowCommentSprint: false,

            expiredAtMenu: false,
            startAtMenu: false,

            expiredAtModel: null,
            startAtModel: null,
            durationModel: 1,
        };
    },
    created() {
        this.durationModel = this.duration;
        this.startAtModel = this.startAt;
        this.expiredAtModel = this.expiredAt;
    },
    computed: {
        ...mapGetters({
            sprintDetail: 'task/sprintDetailResult',
        }),
        executorsList: {
            get() {
                return this.sprintDetail ? this.sprintDetail?.members?.executors : [];
            },
        },
        responsibleList: {
            get() {
                return this.sprintDetail ? this.sprintDetail?.members?.responsible : [];
            },
        },
        observersList: {
            get() {
                return this.sprintDetail ? this.sprintDetail?.members?.observers : [];
            },
        },
        taskUser: {
            get() {
                return this.sprintDetail ? this.sprintDetail.user : false;
            },
        },
        comments: {
            get() {
                return this.sprintDetail ? this.sprintDetail.comments : [];
            },
        },
        durationList() {
            return SPRINT_DURATIONS_LIST;
        },
        estimatedEndDate() {
            if (this.startAtModel) {
                return new moment(this.startAtModel).add('days', this.durationModel).format('DD.MM.YYYY');
            }
            return '';
        },
        duration: {
            get() {
                return this.sprintDetail ? this.sprintDetail.duration : '';
            },
            set(value) {
                this.sprintDetail.duration = value;
            }
        },
        startAt: {
            get() {
                return this.sprintDetail ? this.sprintDetail.start_period : '';
            },
            set(value) {
                this.sprintDetail.start_period = value;
            }
        },
        expiredAt: {
            get() {
                return this.sprintDetail ? this.sprintDetail.end_period : '';
            },
            set(value) {
                this.sprintDetail.end_period = value;
            }
        },
        storyPoints: {
            get() {
                return this.sprintDetail ? this.sprintDetail.story_points : {
                    fact: 0,
                    plan: 0,
                };
            },
        },
        user: {
            get() {
                return this.sprintDetail ? this.sprintDetail.user : false;
            },
        },
    },
    methods: {
        ...mapActions({
            updateSprint: 'task/updateSprint',
        }),
        setStartAt: function () {
            let sprint = {
                sprintId: this.sprintDetail.id,
                start_period: this.startAtModel,
            };

            this.updateSprint(sprint);
        },
        setDuration: function () {
            let sprint = {
                sprintId: this.sprintDetail.id,
                duration: this.durationModel,
            };

            this.updateSprint(sprint);
        },
        setExpiredAt: function () {
            let sprint = {
                sprintId: this.sprintDetail.id,
                end_period: this.expiredAtModel,
            };

            this.updateSprint(sprint);
        },
        weekDay(date) { //todo to helper
            return new Date(date).toLocaleString('ru-RU', {weekday: 'short'});
        },
    },
    watch: {
        sprintDetail() {
            this.durationModel = this.durationModel ? this.durationModel : this.duration;
            this.startAtModel = this.startAtModel ? this.startAtModel : this.startAt;
            this.expiredAtModel = this.expiredAtModel ? this.expiredAtModel : this.expiredAt;
        }
    }
};
</script>

<style scoped>

</style>
