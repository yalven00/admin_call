<template>
    <div class="kanban-task-item kanban-task-item__move" draggable="false">
        <div class="kanban-task-tem__header">
            <div class="kanban-task-tem__header-name">
                <i :class="getClassByType(task.type)"></i>

                <div class="task-item-name">
                    <span class="task-item-name__text" @click="() => viewTask(task)">{{ task.title }}
                    <i :class="getClassByPriority(task.priority)"></i>
                </span>
                </div>
            </div>
            <div class="call-task" v-if="false">
                <i aria-hidden="true" class="icon-phone"></i>
                <span class="call-task__time">00:12</span>
                <div class="info-group__count"><i class="icon-users-alt"></i>3</div>
            </div>
            <div class="btn__not-bg btn-active-menu childe-hover">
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
            </div>
        </div>
        <div class="kanban-task-item__description" @click="() => viewTask(task)">
            {{ task.description }}
        </div>
        <div class="kanban-task-item__autor">
            Я автор
        </div>
        <div class="kanban-task-item__tool">
            <div class="kanban-task-item__tool-left">
                <div class="active-user-task__img">
                    <div class="active-user-task__img-item"
                         style="background-image: url('/img/user.jpeg');"></div>
                    <div class="active-user-task__img-item"
                         style="background-image: url('/img/user.jpeg');"></div>
                    <div class="active-user-task__img-item">+9</div>
                </div>
                <div v-if="task.count_sub_tasks > 0" class="child-task">
                    <i class="icon-hierarchy"></i>{{ task.count_sub_tasks }}
                </div>

                <div class="data-block date-late" v-if="deadline">
                    <i class="icon-deadline"></i> {{ deadline }}
                </div>
            </div>
            <div class="task-list__item-tag">
                <div class="tag-label" v-for="tag in task.tags">{{ tag.title }}</div>
            </div>
        </div>
    </div>
</template>

<script>
import moment from "moment/moment";

export default {
    data() {
        return {
            editBtns: [
                { title: 'Редактировать' },
                { title: 'Удалить' },
            ],
        };
    },
    computed: {
        deadline() {
            if (this.task.expired_at) {
                return new moment(this.task.expired_at).format('DD.MM');
            }
            return '';
        },
    },
    props: {
        task: Object,
    },
    methods: {
        viewTask(task) {
            this.$router.push({name: 'task-view', params: {id: task.id, slug:task.slug}});
        },
        getClassByType(type) {
            if (type === 1) {
                return 'icon-check-circle task-list__item-type';
            } else if (type === 2) {
                return 'icon-file-check task-list__item-type';
            }
            return '';
        },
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
    },
};
</script>
