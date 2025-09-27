<template>
    <div class="task-list-area task-list-area__row task-list-area__sprint">
        <div class="list-block__row-header list-block__row-header__sprint sprint-finish-list">
            <div class="task-list-block__row-header__name">
                <div class="status_finish__bg status_finish status-tab"
                     v-bind:class="{ active: finishSprint }" @click="finishSprint = !finishSprint"><i
                    class="icon-priority_low"></i>завершена ({{ countTasksDone }})
                </div>
            </div>

            <div class="task-tools-area" v-if="finishSprint && countTasksDone">
                <div class="task-list-block__row-header__name-tool"></div>
                <div class="task-list-block__row-header__role">Моя роль</div>
                <div class="task-list-block__row-header__executor">Исполнитель</div>
                <div class="task-list-block__row-header__deadline">Дедлайн</div>
                <div class="task-list-block__row-header__tag">Теги</div>
            </div>
        </div>

        <div class="task-name-area " v-if="finishSprint">
            <div class="task-name-area__scroll">
                <div v-for="task in tasksDone" :data-numbertask="task.id">
                    <TaskNameArea
                        :task="task"
                        :showSubTask="showSubTask"
                        @open-sub-task="openSubTask"
                    />
                </div>
            </div>
        </div>
        <div class="task-tools-area" v-if="finishSprint">
            <div v-for="task in tasksDone" :data-numbertask="task.id">
                <TaskToolsArea
                    :task="task"
                    :showSubTask="showSubTask"
                />
            </div>
        </div>

        <div class="list-block__row-header list-block__row-header__sprint sprint-work-list">
            <div class="task-list-block__row-header__name">
                <div class="status_work__bg status_work status-tab" v-bind:class="{ active: workSprint }"
                     @click="workSprint = !workSprint"><i class="icon-priority_low"></i>в работе
                    ({{ countTasksInWork }})
                </div>
            </div>

            <div class="task-tools-area" v-if="workSprint && countTasksInWork">
                <div class="task-list-block__row-header__name-tool"></div>
                <div class="task-list-block__row-header__role">Моя роль</div>
                <div class="task-list-block__row-header__executor">Исполнитель</div>
                <div class="task-list-block__row-header__deadline">Дедлайн</div>
                <div class="task-list-block__row-header__tag">Теги</div>
            </div>
        </div>

        <div class="task-name-area " v-if="workSprint">
            <div class="task-name-area__scroll">
                <div v-for="task in tasksInWork" :data-numbertask="task.id">
                    <TaskNameArea
                        :task="task"
                        :showSubTask="showSubTask"
                        @open-sub-task="openSubTask"
                    />
                </div>
            </div>
        </div>
        <div class="task-tools-area" v-if="workSprint">
            <div v-for="task in tasksInWork" :data-numbertask="task.id">
                <TaskToolsArea
                    :task="task"
                    :showSubTask="showSubTask"
                />
            </div>
        </div>

        <div class="list-block__row-header list-block__row-header__sprint sprint-new-list">
            <div class="task-list-block__row-header__name">
                <div class="status_new__bg status_new status-tab" v-bind:class="{ active: queueSprint }"
                     @click="queueSprint = !queueSprint"><i class="icon-priority_low"></i>в очереди
                    ({{ countTasksNew }})
                </div>
            </div>

            <div class="task-tools-area" v-if="queueSprint && countTasksNew">
                <div class="task-list-block__row-header__name-tool"></div>
                <div class="task-list-block__row-header__role">Моя роль</div>
                <div class="task-list-block__row-header__executor">Исполнитель</div>
                <div class="task-list-block__row-header__deadline">Дедлайн</div>
                <div class="task-list-block__row-header__tag">Теги</div>
            </div>
        </div>

        <div class="task-name-area " v-if="queueSprint">
            <div class="task-name-area__scroll">
                <div v-for="task in tasksNew" :data-numbertask="task.id">
                    <TaskNameArea
                        :task="task"
                        :showSubTask="showSubTask"
                        @open-sub-task="openSubTask"
                    />
                </div>
            </div>
        </div>
        <div class="task-tools-area" v-if="queueSprint">
            <div v-for="task in tasksNew" :data-numbertask="task.id">
                <TaskToolsArea
                    :task="task"
                    :showSubTask="showSubTask"
                />
            </div>
        </div>

    </div>
</template>

<script>
import TaskNameArea from "@/pages/tasks/task/components/list/TaskNameArea";
import TaskToolsArea from "@/pages/tasks/task/components/list/TaskToolsArea";
import TopBox from "@/pages/tasks/components/TopBox";
import Filters from "@/pages/tasks/task/Filters";
import InfoTopBlock from "./InfoTopBlock";
import {mapGetters} from "vuex";
export default {
    components: {
        TopBox,
        Filters,
        InfoTopBlock,
        TaskNameArea,
        TaskToolsArea,
    },
    name: "TaskListArea",
    computed: {
        ...mapGetters({
            // sprintDetail: 'task/sprintDetailResult',
            // sprintDetailRequest: 'task/sprintDetailRequest',
            taskListFilters: 'task/taskListFilters',

            taskListRequest: 'task/taskListRequest',
            taskListResult: 'task/taskListResult',
        }),
        dragOptions() {
            return {
                animation: 0,
                group: 'tasks',
                disabled: false,
                ghostClass: 'ghost-task',
                handle: '.task-item-name',
                sort: false
            };
        },
        tasksNew() {
            try {
                return this.taskListResult.new;
            } catch (error) {
                return [];
            }
        },
        tasksDone() {
            try {
                return this.taskListResult.done;
            } catch (error) {
                return [];
            }
        },
        tasksInWork() {
            try {
                return this.taskListResult.in_work;
            } catch (error) {
                return [];
            }
        },
        countTasksNew() {
            return this.tasksNew ? this.tasksNew.length : 0;
        },
        countTasksDone() {
            return this.tasksDone ? this.tasksDone.length : 0;
        },
        countTasksInWork() {
            return this.tasksInWork ? this.tasksInWork.length : 0;
        },
    },
    data() {
        return {
            finishSprint: false,
            workSprint: false,
            queueSprint: false,
            showSubTask: {}
        };
    },
    methods:{
        openSubTask: function (showSubTask) {
            this.showSubTask = showSubTask;
        },
    },
};
</script>

<style scoped>

</style>
