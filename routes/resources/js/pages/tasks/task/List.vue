<template>
    <div class="container-content admin-panel">
        <div class="content-all-area content-all-area__column">
            <TopBox/>

            <div class="task-list-block">
                <Filters
                    @filters="loadData"
                />
                <div class="list-block__row-header">
                    <div class="task-list-block__row-header__name">Название</div>
                    <div class="task-tools-area">
                        <div class="task-list-block__row-header__name-tool"></div>
                        <div class="task-list-block__row-header__status">Статус</div>
                        <div class="task-list-block__row-header__role">Моя роль</div>
                        <div class="task-list-block__row-header__executor">Исполнитель</div>
                        <div class="task-list-block__row-header__deadline">Дедлайн</div>
                        <div class="task-list-block__row-header__tag">Теги</div>
                    </div>
                </div>

                <div class="task-list-area hierarchy-list" v-if="taskListResult.length">
                    <div class="task-name-area ">
                        <div class="task-name-area__scroll">
                            <div v-for="task in taskListResult" :data-numbertask="task.id">
                                <TaskNameArea
                                    :task="task"
                                    :showSubTask="showSubTask"
                                    @open-sub-task="openSubTask"
                                />
                            </div>
                        </div>
                    </div>
                    <div class="task-tools-area">
                        <div v-for="task in taskListResult" :data-numbertask="task.id">
                            <TaskToolsArea
                                :task="task"
                                :showSubTask="showSubTask"
                            />
                        </div>
                    </div>
                </div>

                <div class="v-application text-center">
                    <v-pagination
                        v-if="taskLastPage > 1 && !taskListRequest"
                        v-model="page"
                        :length="taskLastPage"
                    />
                </div>
            </div>
        </div>
    </div>
</template>

<script>
import TopBox from "@/pages/tasks/components/TopBox";
import Filters from "./Filters";
import {mapActions, mapGetters} from 'vuex';
import TaskNameArea from "./components/list/TaskNameArea";
import TaskToolsArea from "./components/list/TaskToolsArea";

export default {
    components: {
        TaskToolsArea,
        TaskNameArea,
        TopBox,
        Filters
    },
    data() {
        return {
            page: 1,
            showSubTask: {},
            filters: {},
        };
    },
    mounted() {
        this.loadData();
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
        }),
        loadData: function (filters) {
            this.filters = filters || {};
            this.getListTasks({
                page: this.page,
                filters: this.filters,
                params: {view: 'list'}
            });
        },
        openSubTask: function (showSubTask) {
            this.showSubTask = showSubTask;
        },
    },
    watch: {
        page: function () {
            this.loadData(this.filters);
        },
    },

};
</script>
