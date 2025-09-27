<template>
    <div>
        <div class="task-list__item tooltip-available">
            <div class="task-list__item-name">
                <div class="priority-type ">
                    <div class="btn__not-bg">
                        <i :class="getClassByPriority(task.priority)"></i>
                    </div>
                </div>
            </div>
            <div class="task-list__item-status">
                <div class="status_new__bg status_new ">
                    <i class="icon-plus"></i>{{ task.status_name }}
                </div>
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

            <div class="include-info">
                <div class="child-task"><i class="icon-hierarchy"></i>{{ task.count_sub_tasks }}</div>
                <div class="task-file"><i class="icon-paperclip"></i>{{ task.count_files }}</div>
            </div>
        </div>

        <div class="task-parent-area active" v-if="task.count_sub_tasks > 0 && showSubTask[task.id]">
            <div v-for="stask in task.sub_tasks" :data-numbertask="stask.id">
                <tree-task-tools-area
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
} from "@/store/modules/task/consts";

export default {
    name: 'tree-task-tools-area',
    components: {},
    data() {
        return {};
    },
    computed: {
        statuses() {
            return STATUSES_LIST;
        },
        priorities() {
            return PRIORITIES_LIST;
        },
    },
    props: {
        task: Object,
        showSubTask: Object,
    },
    methods: {
        ...mapActions({}),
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
