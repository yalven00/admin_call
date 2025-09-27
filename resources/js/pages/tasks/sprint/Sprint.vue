<template>
    <div class="container-content admin-panel">
        <div class="content-all-area content-all-area__column ">
            <TopBox/>
            <div class="task-list-block">
                <InfoTopBlock
                    @show-sprint="showSprint"/>
                <Filters/>

                <TaskListArea/>
            </div>
        </div>
    </div>

</template>

<script>
import {mapActions, mapGetters} from 'vuex';
import TopBox from "@/pages/tasks/components/TopBox";
import Filters from "@/pages/tasks/task/Filters";
import InfoTopBlock from "./components/list/InfoTopBlock";
import TaskListArea from "./components/list/TaskListArea";

export default {
    components: {
        TaskListArea,
        TopBox,
        Filters,
        InfoTopBlock,
    },
    data() {
        return {
            showSubTask: {}
        };
    },
    mounted() {
        this.loadData();
    },
    computed: {
        ...mapGetters({
            sprintDetail: 'task/sprintDetailResult',
            sprintDetailRequest: 'task/sprintDetailRequest',
            taskListFilters: 'task/taskListFilters',
            taskListRequest: 'task/taskListRequest',
            taskListResult: 'task/taskListResult',
        }),
    },
    methods: {
        ...mapActions({
            getSprintById: 'task/getSprintById',
            getListTasks: 'task/getListTasks',
        }),
        loadData: async function () {
            const id = this.$route.params.id || 0;
            // const sprint = this.sprintDetail?.id ? this.sprintDetail : await this.getSprintById({id});
            const sprint = await this.getSprintById({id});

            await this.getListTasks({
                page: 1,
                filters: {...this.taskListFilters, ...{sprint: sprint.id}},
                params: {view: 'kanban'}
            });
        },
        showSprint: function () {
            this.loadData();
        },
    },
    watch: {
        taskListFilters: function () {
            this.loadData();
        },
    },
};
</script>
