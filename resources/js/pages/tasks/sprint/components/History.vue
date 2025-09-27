<template>
    <div class="container-content history-sprint task-card-info">
        <div class="content-all-area content-all-area__column ">
            <div class="top-box">
                <div class="tob-box__row">
                    <div class="tob-box__name-user">
                        <h2>История спринтов задачи “{{ task.title }}”</h2>
                    </div>

                    <div class="active-button-list">
                        <div class="btn__not-bg" @click="() => closeModal()"><i class="icon-times"></i></div>
                    </div>
                </div>
            </div>
            <div class="task-list-area task-list-area__row history-sprint-list task-list-area__sprint">
                <HistoryItemBlock
                    v-for="sprint in sprints"
                    :key="sprint.id"
                    :sprint="sprint"
                />
            </div>
        </div>
    </div>

</template>

<script>

import {mapActions} from "vuex";
import {TaskService} from "@/services/Task.service";
import HistoryItemBlock from "./list/HistoryItemBlock";

export default {
    name: "sprint-history",
    components: {HistoryItemBlock},
    props: {
        task: Object,
    },
    mounted() {
        this.loadData();
    },
    data() {
        return {
            sprints: [],
        };
    },
    methods: {
        ...mapActions({
            getSprintList: 'task/getSprintList',
        }),
        closeModal() {
            this.$emit('close-form-modal');
        },
        loadData: async function () {
            const {sprints} = await TaskService.getSprintList({
                page: 1,
                filters: {task: this.task.id,},
                params: {view: 'with-tasks'}
            });

            this.sprints = sprints;
        },
        viewSprint(sprint) {
            this.$router.push({name: 'tasks-sprint', params: {id: sprint.id}});
        },
    },
};
</script>

<style scoped>

</style>
