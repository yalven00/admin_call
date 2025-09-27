<template>
    <div class="container-content modal-supertask">
        <div class="content-all-area content-all-area__column ">
            <div class="top-box">
                <div class="tob-box__row">
                    <div class="tob-box__name-user">
                        <h2>{{ title }}</h2>
                    </div>
                    <div class="active-button-list">
                        <div class="btn__not-bg" @click="()=> closeModal()"><i class="icon-times"></i></div>
                    </div>
                </div>
            </div>
            <div class="task-list-block">
                <Filters
                    @filters="loadData"
                />
                <v-overlay :value="taskListRequest">
                    <v-progress-circular
                        indeterminate
                        size="64"
                    ></v-progress-circular>
                </v-overlay>

                <div class="task-list-area hierarchy-list" v-if="taskListResult.length">
                    <div class="task-name-area ">
                        <div class="task-name-area__scroll">
                            <div v-for="task in taskListResult" :data-numbertask="task.id">
                                <TaskNameArea
                                    :task="task"
                                    :showSubTask="showSubTask"
                                    @open-sub-task="openSubTask"
                                    @select-tree-task="selectTreeTask"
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
import Filters from "./Filters";
import TaskNameArea from "./TaskNameArea";
import TaskToolsArea from "./TaskToolsArea";
import {mapActions, mapGetters} from "vuex";

export default {
    name: "modal-select-task",
    components: {
        Filters,
        TaskNameArea,
        TaskToolsArea,
    },
    data() {
        return {
            page: 1,
            showSubTask: {}
        };
    },
    props: {
        type: String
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
        title: function () {
            if (this.type === 'sub-task') {
                return 'Выберите подзадачу';
            }

            if (this.type === 'parent-task') {
                return 'Выберите надзадачу';
            }

            return '';
        },
    },
    methods: {
        ...mapActions({
            getListTasks: 'task/getListTasks',
        }),
        loadData: function () {
            this.getListTasks({
                page: this.page,
                filters: this.taskListFilters,
                params: {view: 'list'}
            });
        },
        closeModal() {
            this.$emit('close-modal');
        },
        openSubTask: function (showSubTask) {
            this.showSubTask = showSubTask;
        },
        selectTreeTask: function (task) {
            this.$emit('select-task', task);
        },
    },
    watch: {
        page: function () {
            this.loadData();
        },
    },
};
</script>

<style scoped>

</style>
