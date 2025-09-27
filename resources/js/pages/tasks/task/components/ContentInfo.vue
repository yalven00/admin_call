<template>
    <div class="content-info">
        <div class="btn-detail-row">
            <div class="btn-detail-row-item  btn-detail"
                 @click="isShowDetail = !isShowDetail; isShowComment = !isShowComment"
                 v-bind:class="{ 'btn-detail-row-item__active': isShowDetail }">Детали
            </div>
            <div class="btn-detail-row-item btn-comment"
                 @click="isShowDetail = !isShowDetail; isShowComment = !isShowComment"
                 v-bind:class="{ 'btn-detail-row-item__active': isShowComment }">Комментарии
            </div>
        </div>

        <div class="detail-task-area" v-if="isShowDetail">
            <div class="detail-task__status">
                <div class="detail-task__title">Статус</div>
                <div class="wrapper-block">
                    <div class="btn-active-menu change-status-task active">
                        <v-menu offset-y>
                            <template v-slot:activator="{ on, attrs }">
                                <div v-bind="attrs"
                                     v-on="on" :class="statusData.itemClass + ' task-card-status_btn'">
                                    <i :class="statusData.iconClass"></i>{{ statusData.name }}<i class="icon-angle-down"></i>
                                </div>
                                <!--                            <span v-bind="attrs"-->
                                <!--                                  v-on="on" class="btn-filter btn__not-bg-color">Статус</span>-->
                            </template>
                            <v-list>
                                <v-list-item
                                    v-for="item in statuses"
                                    :key="item.id"
                                    link
                                    @click="() => setStatus(item.id)">
                                    <v-list-item-icon>
                                        <i :class="item.iconClass"></i>
                                    </v-list-item-icon>
                                    <v-list-item-title :class="item.itemClass">
                                        {{ item.name }}
                                    </v-list-item-title>
                                </v-list-item>
                            </v-list>
                        </v-menu>
                    </div>


                    <!--                    <div class="btn-active-menu change-status-task ">-->
                    <!--                        <div class="status_work__bg status_work task-card-status_btn"><i-->
                    <!--                            class="icon-play-video"></i>в работе<i class="icon-angle-down"></i>-->
                    <!--                        </div>-->
                    <!--                        <div class="dropdown-block">-->
                    <!--                            <div class="dropdown-block__item">-->
                    <!--                                <div class="status_new"><i class="icon-plus"></i>в очереди</div>-->
                    <!--                            </div>-->
                    <!--                            <div class="dropdown-block__item">-->
                    <!--                                <div class="status_work"><i class="icon-play-video"></i>в работе</div>-->
                    <!--                            </div>-->
                    <!--                            <div class="dropdown-block__item">-->
                    <!--                                <div class="status_finish"><i class="icon-stop-video"></i>завершена-->
                    <!--                                </div>-->
                    <!--                            </div>-->
                    <!--                        </div>-->
                    <!--                    </div>-->
                </div>

                <div class="detail-task__title">Приоритет</div>

                <div class="wrapper-block">
                    <v-menu offset-y>
                        <template v-slot:activator="{ on, attrs }">
                            <!--                            <div v-bind="attrs"-->
                            <!--                                 v-on="on" class="detail-task__title">Приоритет-->
                            <!--                            </div>-->
                            <div v-bind="attrs" v-on="on"
                                 :class="priorityData.itemClass + ' task-card-status_btn'">
                                <i :class="priorityData.iconClass"></i>
                                {{ priorityData.name }}<i class="icon-angle-down"></i>
                            </div>
                            <!--                            <span v-bind="attrs"-->
                            <!--                                  v-on="on" class="btn-filter btn__not-bg-color">Приоритет</span>-->
                        </template>
                        <v-list>
                            <v-list-item
                                v-for="item in priorities"
                                :key="item.id"
                                link
                                @click="() => setPriority(item.id)">
                                <v-list-item-icon>
                                    <i :class="item.iconClass"></i>
                                </v-list-item-icon>
                                <v-list-item-title :class="item.itemClass">
                                    {{ item.name }}
                                </v-list-item-title>
                            </v-list-item>
                        </v-list>
                    </v-menu>


                    <!--                    <div class="btn-active-menu change-status-task ">-->
                    <!--                        <div class="status_work__bg status_work task-card-status_btn"><i-->
                    <!--                            class="icon-play-video"></i>в работе<i class="icon-angle-down"></i>-->
                    <!--                        </div>-->
                    <!--                        <div class="dropdown-block">-->
                    <!--                            <div class="dropdown-block__item">-->
                    <!--                                <div class="status_new"><i class="icon-plus"></i>в очереди</div>-->
                    <!--                            </div>-->
                    <!--                            <div class="dropdown-block__item">-->
                    <!--                                <div class="status_work"><i class="icon-play-video"></i>в работе</div>-->
                    <!--                            </div>-->
                    <!--                            <div class="dropdown-block__item">-->
                    <!--                                <div class="status_finish"><i class="icon-stop-video"></i>завершена-->
                    <!--                                </div>-->
                    <!--                            </div>-->
                    <!--                        </div>-->
                    <!--                    </div>-->
                </div>

                <div class="detail-task__title">Теги
                    <button class="btn-round"><i class="icon-plus"></i></button>
                </div>

                <div class="tag-label" v-for="tag in tags">{{ tag.title }}</div>
            </div>
            <div class="detail-task__users border-bottom">

                <div v-if="taskUser" class="detail-task__title ">Автор

                    <button v-if="false" class="btn-round tooltipe-hover"><i class="icon-plus"></i>
                        <span class="tooltipe">Назначить исполнителя</span>
                    </button>

                    <div v-if="false" class="active-user-task__img task-add-user tooltipe-hover">
                        <div class="active-user-task__img-item"
                             style="background-image: url('/img/user.jpeg');"></div>
                        <span class="tooltipe">Назначить себя</span>
                    </div>
                </div>

                <div class="detail-task__users__autor" v-if="taskUser">
                    <chat-avatar :user="taskUser"/>
                </div>

                <div class="detail-task__title">
                    Исполнитель
                    <v-menu
                        v-model="selectExecutorsMenu"
                        :close-on-content-click="false"
                        :nudge-width="200"
                        offset-x
                    >
                        <template v-slot:activator="{ on, attrs }">
                            <button v-bind="attrs"
                                    v-on="on" class="btn-round tooltipe-hover"><i class="icon-plus"></i>
                                <span class="tooltipe">Назначить исполнителя</span>
                            </button>
                        </template>

                        <UsersListGroup
                            title="Исполнители"
                            :selected="executorsList"
                            @save="setExecutors"
                            @cancel="selectExecutorsMenu = false"
                        />
                    </v-menu>

                    <div class="active-user-task__img task-add-user tooltipe-hover">
                        <div class="active-user-task__img-item"
                             style="background-image: url('/img/user.jpeg');"></div>
                        <span class="tooltipe">Назначить себя</span>
                    </div>
                </div>

                <div class="detail-task__users__autor">
                    <chat-avatar :user="user" :key="index" v-for="(user, index) in executorsList"/>
                </div>

                <div class="detail-task__title">
                    Ответственный
                    <v-menu
                        v-model="selectResponsibleMenu"
                        :close-on-content-click="false"
                        :nudge-width="200"
                        offset-x
                    >
                        <template v-slot:activator="{ on, attrs }">
                            <button v-bind="attrs"
                                    v-on="on" class="btn-round tooltipe-hover"><i class="icon-plus"></i>
                                <span class="tooltipe">Назначить исполнителя</span>
                            </button>
                        </template>
                        <UsersListGroup
                            title="Ответственные"
                            :selected="responsibleList"
                            @save="setResponsible"
                            @cancel="selectResponsibleMenu = false"
                        />
                    </v-menu>

                    <div class="active-user-task__img task-add-user tooltipe-hover">
                        <div class="active-user-task__img-item"
                             style="background-image: url('/img/user.jpeg');"></div>
                        <span class="tooltipe">Назначить себя</span>
                    </div>
                </div>

                <div class="detail-task__users__autor">
                    <chat-avatar :user="user" :key="index" v-for="(user, index) in responsibleList"/>
                </div>

                <div class="detail-task__title">
                    Наблюдатель
                    <v-menu
                        v-model="selectObserversMenu"
                        :close-on-content-click="false"
                        :nudge-width="200"
                        offset-x
                    >
                        <template v-slot:activator="{ on, attrs }">
                            <button v-bind="attrs"
                                    v-on="on" class="btn-round tooltipe-hover"><i class="icon-plus"></i>
                                <span class="tooltipe">Назначить наблюдателя</span>
                            </button>
                        </template>

                        <UsersListGroup
                            title="Наблюдатели"
                            :selected="observersList"
                            @save="setObservers"
                            @cancel="selectObserversMenu = false"
                        />
                    </v-menu>

                    <!--                    <button class="btn-round">-->
                    <!--                        <i class="icon-plus"></i>-->
                    <!--                    </button>-->
                </div>

                <div class="detail-task__users__autor">
                    <chat-avatar :user="user" :key="index" v-for="(user, index) in observersList"/>
                </div>

            </div>
            <div class="detail-task__date">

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
                <v-text-field
                    v-model="durationModel"
                    hide-details
                    type="number"
                    @change="() => setDuration()"
                    class="date-input date-input-number"
                >
                    <template v-slot:append-outer>
                        <span class="append-input-text">дней</span>
                    </template>
                </v-text-field>

                <div class="date_details-input" v-show="estimatedEndDate">
                    Предположительная дата окончания:
                    <span class="date-end"> {{ estimatedEndDate }}</span>
                </div>

                <div class="detail-task__title">Дедлайн</div>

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
                            append-icon="icon-angle-down"
                            class="date-input"
                        ></v-text-field>
                    </template>
                    <v-date-picker
                        class="v-application v-picker v-card v-picker--date theme--light"
                        v-model="expiredAtModel"
                        no-title
                        @input="expiredAtMenu = false"
                        @change="() => setExpiredAt()"
                        :weekday-format="weekDay"
                        locale="ru-ru"
                    ></v-date-picker>
                </v-menu>

                <div class="detail-task__title">Стори поинты</div>
                <v-text-field
                    v-model="storyPointsModel"
                    hide-details
                    @change="() => setStoryPoints()"
                    type="number"
                    class="date-input date-input-number"
                >
                </v-text-field>
            </div>
        </div>

        <TaskComments
            v-if="isShowComment"
            :comments="comments"
        />

    </div>
</template>

<script>
import {
    TASK_STATUS_DRAFT,
    STATUSES_LIST,
    PRIORITIES_LIST,
    TYPES_LIST,
    ROLES_LIST,
} from "@/store/modules/task/consts";
import {mapActions, mapGetters} from "vuex";
import UsersListGroup from "@/components/users/UsersListGroup";
import ChatAvatar from "@/components/chat/ChatAvatar.vue";
import moment from 'moment';
import TaskComments from "@/pages/tasks/components/comments/Comments";

export default {
    name: "task-content-info",
    components: {
        TaskComments,
        UsersListGroup,
        ChatAvatar
    },
    data() {
        return {
            isShowDetail: true,
            isShowComment: false,
            selectExecutorsMenu: false,
            selectObserversMenu: false,
            selectResponsibleMenu: false,

            expiredAtMenu: false,
            startAtMenu: false,

            expiredAtModel: null,
            startAtModel: null,
            durationModel: 1,
            storyPointsModel: 1,
        };
    },
    computed: {
        ...mapGetters({
            taskDetail: 'task/taskDetailResult',
        }),
        tags: {
            get() {
                return this.taskDetail ? this.taskDetail.tags : [];
            },
        },
        executorsList: {
            get() {
                return this.taskDetail ? this.taskDetail?.members?.executors : [];
            },
        },
        responsibleList: {
            get() {
                return this.taskDetail ? this.taskDetail?.members?.responsible : [];
            },
        },
        observersList: {
            get() {
                return this.taskDetail ? this.taskDetail?.members?.observers : [];
            },
        },
        taskUser: {
            get() {
                return this.taskDetail ? this.taskDetail.user : false;
            },
        },
        comments: {
            get() {
                return this.taskDetail ? this.taskDetail.comments : [];
            },
        },
        statusData: {
            get() {
                if (this.taskDetail && this.taskDetail.status) {
                    const item = this.statuses.find(s => s.id === this.taskDetail.status);
                    return {
                        name: item.name,
                        itemClass: item.itemBgClass,
                        iconClass: item.iconBgClass,
                    };
                }
                return {
                    name: 'Выберите статус',
                    itemClass: '',
                    iconClass: '',
                };
            },
        },
        priorityData: {
            get() {
                if (this.taskDetail && this.taskDetail.priority) {
                    const item = this.priorities.find(s => s.id === this.taskDetail.priority);
                    return {
                        name: item.name,
                        itemClass: item.itemBgClass,
                        iconClass: item.iconBgClass,
                    };
                }
                return {
                    name: 'Выберите приоритет',
                    itemClass: '',
                    iconClass: '',
                };
            },
        },
        roles() {
            return ROLES_LIST;
        },
        types() {
            return TYPES_LIST;
        },
        statuses() {
            return STATUSES_LIST;
            return [
                {
                    id: TASK_STATUS_DRAFT,
                    name: 'Черновик',
                    iconClass: 'status_new',
                    itemClass: 'status_new',
                }, ...STATUSES_LIST
            ];
        },
        priorities() {
            return PRIORITIES_LIST;
        },
        estimatedEndDate() {
            if (this.startAtModel) {
                return new moment(this.startAtModel).add('days', this.durationModel).format('DD.MM.YYYY');
            }
            return '';
        },
        duration: {
            get() {
                return this.taskDetail ? this.taskDetail.duration : '';
            },
            set(value) {
                this.taskDetail.duration = value;
            }
        },
        startAt: {
            get() {
                return this.taskDetail ? this.taskDetail.start_at : '';
            },
            set(value) {
                this.taskDetail.start_at = value;
            }
        },
        expiredAt: {
            get() {
                return this.taskDetail ? this.taskDetail.expired_at : '';
            },
            set(value) {
                this.taskDetail.expire_at = value;
            }
        },
        storyPoints: {
            get() {
                return this.taskDetail ? this.taskDetail.story_points : '';
            },
            set(value) {
                this.taskDetail.story_points = value;
            }
        },
    },
    props: {},
    methods: {
        ...mapActions({
            setTaskDetail: 'task/setTaskDetail',
        }),
        setStatus: function (status) {
            this.setTaskDetail({
                ...this.taskDetail, ...{
                    status: status,
                    isEditMode: true,
                }
            });
        },
        setPriority: function (priority) {
            this.setTaskDetail({
                ...this.taskDetail, ...{
                    priority: priority,
                    isEditMode: true,
                }
            });
        },
        setExecutors: function (data) {
            let members = this.taskDetail?.members || {};
            this.setTaskDetail({
                ...this.taskDetail, ...{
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
            let members = this.taskDetail?.members || {};
            this.setTaskDetail({
                ...this.taskDetail, ...{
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
            let members = this.taskDetail?.members || {};
            this.setTaskDetail({
                ...this.taskDetail, ...{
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
            this.setTaskDetail({
                ...this.taskDetail, ...{
                    start_at: this.startAtModel,
                    isEditMode: true,
                }
            });
        },
        setDuration: function () {
            this.setTaskDetail({
                ...this.taskDetail, ...{
                    duration: this.durationModel,
                    isEditMode: true,
                }
            });
        },
        setStoryPoints: function () {
            this.setTaskDetail({
                ...this.taskDetail, ...{
                    story_points: this.storyPointsModel,
                    isEditMode: true,
                }
            });
        },
        setExpiredAt: function () {
            this.setTaskDetail({
                ...this.taskDetail, ...{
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
        taskDetail: function () {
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
