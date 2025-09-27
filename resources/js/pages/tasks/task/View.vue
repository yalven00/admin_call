<template>
    <!--        <v-overlay :value="taskDetailRequest">-->
    <!--            <v-progress-circular-->
    <!--                indeterminate-->
    <!--                size="64"-->
    <!--            ></v-progress-circular>-->
    <!--        </v-overlay>-->
    <task-form
        :task="taskDetail"
    />
</template>

<script>
import {mapActions, mapGetters} from 'vuex';
import TaskForm from "./components/Form";

export default {
    components: {
        TaskForm,
    },
    data() {
        return {};
    },
    created() {
        this.getData();
    },
    beforeDestroy() {
        this.resetTaskDetail();
    },
    computed: {
        ...mapGetters({
            taskDetail: 'task/taskDetailResult',
        }),
    },
    methods: {
        ...mapActions({
            getTaskById: 'task/getTaskById',
            resetTaskDetail: 'task/resetTaskDetail',
        }),
        getData: function () {
            const id = this.$route.params.id;
            this.getTaskById({id});
        }
    },
    watch: {
        $route() {
            this.getData();
        }
    }

};
</script>
