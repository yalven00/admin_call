<template>
    <sprint-form/>
</template>

<script>
import {mapActions, mapGetters} from 'vuex';
import SprintForm from "./components/Form";

export default {
    components: {
        SprintForm,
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
    },
    watch: {
        $route() {
            this.loadData();
        }
    },
};
</script>
