<template>
    <div>
        <div class="task-list__item tooltip-available"
             v-bind:class="{'only-watch': isOnlyWatch }">
            <div class="task-list__item-name">
                <div v-if="task.count_sub_tasks > 0" class="child-task">
                    <i class="icon-hierarchy"></i>{{ task.count_sub_tasks }}
                </div>
                <div class="priority-type btn-active-menu">
                    <v-menu
                        offset-y
                        :disabled="!isChangePriority"
                    >
                        <template v-slot:activator="{ on, attrs }">
                            <v-btn
                                icon
                                small
                                v-bind="attrs"
                                v-on="on"
                            >
                                <i :class="getClassByPriority(task.priority)"></i>
                            </v-btn>
                        </template>

                        <v-list>
                            <v-list-item
                                v-for="(item, index) in priorities"
                                :key="item.id"
                                link
                                @click="() => setPriority(task, item.id)"
                            >
                                <v-list-item-icon>
                                    <i :class="item.iconClass"></i>
                                </v-list-item-icon>
                                <v-list-item-title>
                                    {{ item.name }}
                                </v-list-item-title>
                            </v-list-item>
                        </v-list>
                    </v-menu>

                    <!--                    <div class="btn__not-bg tooltipe-hover" data-tooltip="change-priority"-->
                    <!--                         data-type-tooltipe="bottom">-->
                    <!--                        <i class="priority_critical icon-priority_critical"></i>-->
                    <!--                    </div>-->
                    <!--                    <div class="dropdown-block">-->
                    <!--                        <div class="dropdown-block__item checkbox">-->
                    <!--                            <div class="priority_critical">-->
                    <!--                                <i class="icon-priority_critical"></i>критичный-->
                    <!--                            </div>-->
                    <!--                        </div>-->
                    <!--                        <div class="dropdown-block__item checkbox">-->
                    <!--                            <div class="priority_high">-->
                    <!--                                <i class="icon-priority_high"></i>высокий-->
                    <!--                            </div>-->
                    <!--                        </div>-->
                    <!--                        <div class="dropdown-block__item checkbox">-->
                    <!--                            <div class="priority_standart">-->
                    <!--                                <i class="icon-priority_standart"></i>средний-->
                    <!--                            </div>-->
                    <!--                        </div>-->
                    <!--                        <div class="dropdown-block__item checkbox">-->
                    <!--                            <div class="priority_low">-->
                    <!--                                <i class="icon-priority_low"></i>низкий-->
                    <!--                            </div>-->
                    <!--                        </div>-->
                    <!--                        <div class="dropdown-block__item checkbox">-->
                    <!--                            <div class="priority_minor">-->
                    <!--                                <i class="icon-priority_minor"></i>незначительный-->
                    <!--                            </div>-->
                    <!--                        </div>-->
                    <!--                    </div>-->
                </div>
            </div>
            <div class="task-list__item-status">
                <v-menu
                    :disabled="!isChangeStatus"
                    offset-y
                >
                    <template v-slot:activator="{ on, attrs }">
                        <v-btn
                            text
                            x-small
                            v-bind="attrs"
                            v-on="on"
                        >
                            {{ task.status_name }}
                        </v-btn>
                    </template>

                    <v-list>
                        <v-list-item
                            v-for="(item, index) in statuses"
                            :key="item.id"
                            link
                            @click="() => setStatus(task, item.id)"
                        >
                            <v-list-item-icon>
                                <i :class="item.iconClass"></i>
                            </v-list-item-icon>
                            <v-list-item-title :class="item.itemClass">
                                {{ item.name }}
                            </v-list-item-title>
                        </v-list-item>
                    </v-list>
                </v-menu>


                <!--                <div class="btn-active-menu">-->
                <!--                    <div class="status_new__bg status_new tooltipe-hover" data-tooltip="change-status"-->
                <!--                         data-type-tooltipe="bottom">-->
                <!--                        <i class="icon-plus"></i>новая-->
                <!--                    </div>-->

                <!--                    <div class="dropdown-block">-->
                <!--                        <div class="dropdown-block__item">-->
                <!--                            <div class="status_new"><i class="icon-plus"></i>новая</div>-->
                <!--                        </div>-->
                <!--                        <div class="dropdown-block__item">-->
                <!--                            <div class="status_work"><i class="icon-play-video"></i>в работе</div>-->
                <!--                        </div>-->
                <!--                        <div class="dropdown-block__item">-->
                <!--                            <div class="status_finish"><i class="icon-stop-video"></i>завершена</div>-->
                <!--                        </div>-->
                <!--                    </div>-->
                <!--                </div>-->
            </div>
            <div class="task-list__item-role">
                <i v-if="task.role.id === 0" class="icon-eye"></i>
                {{ task.role.name }}
            </div>

            <div class="task-list__item-executor">
                <div class="active-user-task__img">
                    <div class="active-user-task__img-item"
                         style="background-image: url('/img/user.jpeg')"></div>
                    <div class="active-user-task__img-item"
                         style="background-image: url('/img/user.jpeg')"></div>
                    <div class="active-user-task__img-item tooltipe-hover" data-tooltip="add-user"
                         data-type-tooltipe="bottom">+9
                    </div>
                </div>
            </div>

            <div class="task-list__item-deadline">
                <v-menu
                    :disabled="!isChangeExpired_at"
                    :nudge-right="40"
                    transition="scale-transition"
                    offset-y
                    min-width="auto"
                >
                    <template v-slot:activator="{ on, attrs }">
                        <div v-bind="attrs" v-on="on" :class="(task.expired_at ? 'data-block date-late': '')">
                            <span v-if="task.expired_at">{{ task.expired_at | deadlineFormat }}</span>
                            <v-btn
                                v-else
                                tile
                                small
                                text
                            >
                                <v-icon v-if="isChangeExpired_at">
                                    mdi-plus
                                </v-icon>
                                <v-icon v-else>
                                    mdi-cancel
                                </v-icon>
                            </v-btn>
                        </div>
                    </template>
                    <v-date-picker
                        class="v-application v-picker v-card v-picker--date theme--light"
                        v-model="task.expired_at"
                        @change="() => setExpiredAt()"
                        :weekday-format="weekDay"
                        locale="ru-ru"
                    ></v-date-picker>
                </v-menu>
            </div>

            <div class="task-list__item-tag">
                <div class="tag-label" v-for="tag in task.tags">{{ tag.title }}</div>
            </div>

            <div class="edit-task-area1">
                <v-menu offset-y>
                    <template v-slot:activator="{ on, attrs }">
                        <i v-bind="attrs"
                           v-on="on" class="icon-ellipsis-v"></i>
                    </template>
                    <v-list>
                        <v-list-item
                            link
                            v-for="(item, i) in editBtns"
                            :key="i"
                        >
                            <v-list-item-title>{{ item.title }}</v-list-item-title>
                        </v-list-item>
                    </v-list>
                </v-menu>

                <!--                <button class="btn__not-bg tooltipe-hover" data-tooltip="add-subtask"-->
                <!--                        data-type-tooltipe="bottom"><i class="icon-subtask"></i></button>-->
                <!--                <button class="btn__not-bg"><i class="icon-supertask"></i></button>-->
                <!--                <div class="btn__not-bg btn-active-menu childe-hover"><i class="icon-ellipsis-v"></i>-->
                <!--                    <ul class="chat_cart__active_menu">-->
                <!--                        <li class="chat_cart__active_menu__item">Редактировать</li>-->
                <!--                        <li class="chat_cart__active_menu__item remove">Удалить</li>-->
                <!--                    </ul>-->
                <!--                </div>-->
            </div>

            <span class="tooltipe tooltipe-air tooltipe-rename-task">Переименовать</span>
            <span class="tooltipe tooltipe-air tooltipe-add-subtask">Добавить подзадачу</span>
            <span class="tooltipe tooltipe-air tooltipe-change-priority"
                  style="left: 662.547px; top: 182.398px;">Изменить приоритет</span>
            <span class="tooltipe tooltipe-air tooltipe-change-status"
                  style="left: 735.547px; top: 181.195px;">Изменить статус</span>
            <span class="tooltipe tooltipe-air tooltipe-add-user"
                  style="left: 948.977px; top: 180.398px;">Добавить исполнителя</span>
            <span class="tooltipe tooltipe-air tooltipe-add-deadline">Добавить дедлайн</span>
        </div>

        <div class="task-parent-area active" v-if="task.count_sub_tasks > 0 && showSubTask[task.id]">
            <div v-for="stask in task.sub_tasks" :data-numbertask="stask.id">
                <task-tools-area
                    :task="stask"
                    :showSubTask="showSubTask"
                />
            </div>
        </div>
    </div>
</template>

<script>

import {mapActions} from "vuex";

import {
    STATUSES_LIST,
    PRIORITIES_LIST,
    TASK_ROLE_ALL,
} from "@/store/modules/task/consts";
import moment from 'moment';
import Vue from "vue";

Vue.filter('deadlineFormat', function (value) {
    return new moment(value).format('DD.MM');
});

export default {
    name: 'task-tools-area',
    components: {},
    data() {
        return {
            editBtns: [
                {title: 'Редактировать'},
                {title: 'Удалить'},
            ],
        };
    },
    computed: {
        statuses() {
            return STATUSES_LIST;
        },
        priorities() {
            return PRIORITIES_LIST;
        },
        isOnlyWatch() {
            return this.task.role.id === TASK_ROLE_ALL;
        },
        isChangeStatus() {
            return this.task.permissions.is_change_status;
        },
        isChangePriority() {
            return this.task.permissions.is_change_priority;
        },
        isChangeExpired_at() {
            return this.task.permissions.is_change_expired_at;
        },
        // deadline() {
        //     if (this.task.expired_at) {
        //         return new moment(this.task.expired_at).format('DD.MM');
        //     }
        //     return '';
        // },
    },
    props: {
        task: Object,
        showSubTask: Object,
    },
    methods: {
        ...mapActions({
            updateTask: 'task/updateTask',
        }),
        getClassByPriority: function (priority) {
            if (priority === 1) {
                return 'priority_low icon-priority_low';
            } else if (priority === 2) {
                return 'priority_standart icon-priority_standart';
            } else if (priority === 3) {
                return 'priority_critical icon-priority_critical';
            }
            return '';
        },
        setPriority: async function (task, priorityId) {
            if (!task.permissions.is_change_priority) {
                return;
            }

            let result = await this.updateTask({
                taskId: task.id,
                priority: priorityId
            });

            this.$set(task, 'priority', result.priority);
        },
        setStatus: async function (task, statusId) {
            if (!task.permissions.is_change_status) {
                return;
            }

            let result = await this.updateTask({
                taskId: task.id,
                status: statusId
            });

            this.$set(task, 'status_name', result.status_name);
            this.$set(task, 'status', result.status);
        },
        setExpiredAt: async function () {
            if (!this.task.permissions.is_change_expired_at) {
                return;
            }

            let result = await this.updateTask({
                taskId: this.task.id,
                expired_at: this.task.expired_at
            });

            this.$set(this.task, 'expired_at', result.expired_at);
        },
        weekDay(date) { //todo to helper
            return new Date(date).toLocaleString('ru-RU', {weekday: 'short'});
        },
        titleDate(dates) {
            return dates
                .map(n => new Date(n).toLocaleString('ru-RU', {
                    weekday: 'short',
                    month: 'short',
                    day: 'numeric',
                }))
                .join(' - ');
        },
    },
};
</script>
