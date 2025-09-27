<template>
    <div class="add-sprint-list-task">
        <div class="add-sprint-list-task-item backlog-list">
            <div class="add-sprint-list-task-header">
                <div class="add-sprint-list-task-header-name">
                    <span class="name-text">Бэклог</span>
                    <button class="btn-round">
                        <i class="icon-plus"></i>
                    </button>
                </div>
                <div class="add-sprint-list-task-header-btn-filter">
                    <div class="btn__not-bg btn-search">
                        <i class="icon-search"></i>
                    </div>
                    <div class="btn__not-bg" v-bind:class="{'show-filter-sprint': showFilter}"
                         @click="showFilter = !showFilter">
                        <i class="icon-filter"></i>
                    </div>
                </div>
            </div>

            <Filters
                v-if="showFilter"
                @filters="loadBacklogData"
            />

            <div class="task-draggable-list-head sprint-new-list">
                <div class="status_new__bg status_new status-tab active">
                    <i class="icon-angle-down"></i>в очереди ({{ backlogCountTasks }})
                </div>
            </div>

            <draggable
                v-bind="dragOptions"
                :list="backlogTasks"
                @start="dragging = true"
                @end="dragging = false"
                @change="onChangeSprint(false, $event)"
            >
                <div v-for="task in backlogTasks" :data-numbertask="task.id">
                    <SubTaskItem
                        :task="task"
                    />
                </div>
            </draggable>

        </div>
        <div class="add-sprint-list-task-item sprint-list">
            <div class="add-sprint-list-task-header">
                <div class="add-sprint-list-task-header-name">
                    <span class="name-text">Спринт</span>
                    <div class="point-task"><i class="icon-story-points"></i>{{ storyPointsFact }}</div>
                </div>
            </div>

            <div class="task-draggable-list-head sprint-work-list" @click="workSprint1 = !workSprint1">
                <div class="status_work__bg status_work status-tab" v-bind:class="{ active: workSprint1 }"><i
                    class="icon-angle-down"></i>в работе ({{ countTasksInWork }})
                </div>
            </div>

            <draggable
                v-bind="dragOptions"
                :list="sprintTasksWork"
                @start="dragging = true"
                @end="dragging = false"
                @change="onChangeSprint(true, $event)"
            >
                <div v-for="task in sprintTasksWork" :data-numbertask="task.id">
                    <SubTaskItem
                        :task="task"
                    />
                </div>
            </draggable>

            <div class="task-draggable-list-head sprint-new-list" @click="queueSprint1 = !queueSprint1">
                <div class="status_new__bg status_new status-tab" v-bind:class="{ active: queueSprint1 }"><i
                    class="icon-angle-down"></i>в очереди ({{ countTasksNew }})
                </div>
            </div>

            <draggable
                v-bind="dragOptions"
                :list="sprintTasksNew"
                @start="dragging = true"
                @end="dragging = false"
                @change="onChangeSprint(true, $event)"
            >
                <div v-for="task in sprintTasksNew" :data-numbertask="task.id">
                    <SubTaskItem
                        :task="task"
                    />
                </div>
            </draggable>
        </div>
    </div>
</template>

<script>
import draggable from 'vuedraggable';
import {mapActions, mapGetters} from "vuex";
import Filters from "./Filters";

import {
    TASK_STATUS_NEW,
} from "@/store/modules/task/consts";
import SubTaskItem from "./list/SubTaskItem";
import {TaskService} from "@/services/Task.service";

export default {
    name: "sprint-task-list",
    components: {
        SubTaskItem,
        Filters,
        draggable,
    },
    computed: {
        ...mapGetters({
            sprintDetail: 'task/sprintDetailResult',
            taskListRequest: 'task/taskListRequest',
            taskListResult: 'task/taskListResult',
            taskCountResult: 'task/taskCountResult',
            taskLastPage: 'task/taskLastPage',
            taskListErrorCode: 'task/taskListErrorCode',
            taskListError: 'task/taskListError',
            taskListFilters: 'task/taskListFilters',
        }),
        sprintTasksNew: {
            get() {
                return this.taskListResult ? this.taskListResult.new : [];
            },
        },
        sprintTasksWork: {
            get() {
                return this.taskListResult ? this.taskListResult.in_work : [];
            },
        },
        backlogCountTasks() {
            return this.backlogTasks ? this.backlogTasks.length : 0;
        },
        countTasksNew() {
            return this.sprintTasksNew ? this.sprintTasksNew.length : 0;
        },
        countTasksInWork() {
            return this.sprintTasksWork ? this.sprintTasksWork.length : 0;
        },
        storyPointsFact: {
            get() {
                return this.sprintDetail ? this.sprintDetail.story_points?.fact : 0;
            },
        },
    },
    data() {
        return {
            dragOptions: {
                animation: 0,
                group: 'sprint',
                disabled: false,
                ghostClass: 'ghost-task',
                class: 'task-draggable-list',
                handle: '.task-item__move',
                // draggable : ".task-item__move"
                sort: false
            },
            showFilter: false,
            workSprint1: false,
            queueSprint1: false,
            dragging: false,
            backlogTasks: [],
        };
    },
    created() {
        this.loadBacklogData();
        this.loadSprintTasks();
    },
    methods: {
        ...mapActions({
            getListTasks: 'task/getListTasks',
            updateTask: 'task/updateTask',
            setSprintDetail: 'task/setSprintDetail',
        }),
        loadBacklogData: async function (filters) {
            const {tasks} = await TaskService.getTaskList({
                    page: 1,
                    filters: {...filters, ...{sprint: null, status: TASK_STATUS_NEW}},
                    params: {view: 'kanban'}
                }
            );

            this.backlogTasks = tasks.new;
        },
        loadSprintTasks: async function () {
            if (!this.sprintDetail) {
                return;
            }
            await this.getListTasks({
                page: 1,
                filters: {...this.taskListFilters, ...{sprint: this.sprintDetail.id}},
                params: {view: 'kanban'}
            });
        },
        onChangeSprint: function (isAttachSprint, {added}) {
            if (!added) {
                return;
            }

            this.updateTask({
                taskId: added.element.id,
                sprint_id: this.sprintDetail.id,
                is_attach_sprint: isAttachSprint
            });

            let factResult = isAttachSprint ? this.sprintDetail.story_points.fact + added.element.story_points :
                this.sprintDetail.story_points.fact - added.element.story_points;

            factResult = factResult < 0 ? 0 : factResult;

            this.setSprintDetail({
                ...this.sprintDetail, ...{
                    story_points: {
                        fact: factResult,
                        plan: this.sprintDetail.story_points.plan,
                    },
                }
            });

        },
    },
};
</script>

<style scoped>

</style>
