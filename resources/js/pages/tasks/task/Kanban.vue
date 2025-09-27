<template>
    <div class="container-content admin-panel">
        <div class="content-all-area content-all-area__column ">
            <TopBox/>
            <div class="task-list-block">
                <Filters
                    @filters="loadData"
                />
                <div class="task-kanban">
                    <div class="task-kanban__item">
                        <div class="task-kanban__item__tool">
                            <div data-tooltip="change-status" data-type-tooltipe="bottom"
                                 class="status_new__bg status_new tooltipe-hover"><i class="icon-plus"></i>новая
                            </div>
                            <button class="btn-round"><i class="icon-plus"></i></button>
                        </div>
                        <div class="kanban-task-scroll">
                            <draggable
                                v-bind="dragOptions"
                                :list="taskListResult.new"
                                @start="dragging = true"
                                @end="dragging = false"
                                @change="onChangeStatus(2, $event)"
                            >
                                <div v-for="task in taskListResult.new" :data-numbertask="task.id">
                                    <KanbanTaskItem
                                        :task="task"
                                    />
                                </div>
                            </draggable>
                        </div>
                    </div>
                    <div class="task-kanban__item">
                        <div class="task-kanban__item__tool">
                            <div data-tooltip="change-status" data-type-tooltipe="bottom"
                                 class="status_work__bg status_work tooltipe-hover"><i class="icon-play-video"></i>в
                                работе
                            </div>
                            <button class="btn-round"><i class="icon-plus"></i></button>
                        </div>
                        <div class="kanban-task-scroll">
                            <draggable
                                v-bind="dragOptions"
                                :list="taskListResult.in_work"
                                @start="dragging = true"
                                @end="dragging = false"
                                @change="onChangeStatus(3, $event)"
                            >
                                <div v-for="task in taskListResult.in_work" :data-numbertask="task.id">
                                    <KanbanTaskItem
                                        :task="task"
                                    />
                                </div>
                            </draggable>
                        </div>
                    </div>
                    <div class="task-kanban__item">
                        <div class="task-kanban__item__tool">
                            <div data-tooltip="change-status" data-type-tooltipe="bottom"
                                 class="status_finish__bg status_finish tooltipe-hover"><i class="icon-stop-video"></i>завершена
                            </div>
                            <button class="btn-round"><i class="icon-plus"></i></button>
                        </div>
                        <div class="kanban-task-scroll">
                            <draggable
                                v-bind="dragOptions"
                                :list="taskListResult.done"
                                @start="dragging = true"
                                @end="dragging = false"
                                @change="onChangeStatus(4, $event)"
                            >
                                <div v-for="task in taskListResult.done" :data-numbertask="task.id">
                                    <KanbanTaskItem
                                        :task="task"
                                    />
                                </div>
                            </draggable>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</template>

<script>
import TopBox from "@/pages/tasks/components/TopBox";
import Filters from "./Filters";
import KanbanTaskItem from "./components/KanbanTaskItem";
import {mapActions, mapGetters} from "vuex";
import draggable from 'vuedraggable';

export default {
    components: {
        TopBox,
        Filters,
        KanbanTaskItem,
        draggable,
    },
    mounted() {
        this.loadData();
    },
    data() {
        return {
            enabled: true,
            dragging: false,
            dragOptions: {
                animation: 0,
                group: 'tasks',
                disabled: false,
                ghostClass: 'ghost-task',
                handle: '.task-item-name',
                sort: false
            },
        };
    },
    computed: {
        ...mapGetters({
            taskListRequest: 'task/taskListRequest',
            taskListResult: 'task/taskListResult',
            taskCountResult: 'task/taskCountResult',
            taskLastPage: 'task/taskLastPage',
            taskListErrorCode: 'task/taskListErrorCode',
            taskListError: 'task/taskListError',
            taskListFilters: 'task/taskListFilters',
        }),
    },
    methods: {
        ...mapActions({
            getListTasks: 'task/getListTasks',
            updateTask: 'task/updateTask',
        }),
        viewTask(task) {
            let slug = 'task-slug';
            this.$router.push({name: 'task-view', params: {id: task.id, slug}});
        },
        loadData: function (filters) {
            this.getListTasks({
                page: this.page,
                filters: filters,
                params: {view: 'kanban'}
            });
        },
        onChangeStatus: function (status, {added}) {
            if (!status || !added) {
                return;
            }
            this.updateTask({
                taskId: added.element.id,
                status: status
            });
        },
    },
    watch: {},
};
</script>
