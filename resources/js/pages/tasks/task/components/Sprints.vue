<template>
    <div>
        <div class="task-card-info__tool-item-name">
            <div class="task-card-info__tool-item-name-left">
                <i class="icon-sprint icon-label"></i>
                <span class="name-text">Спринты</span>
                <button class="btn-round" @click="() => showHistory()"><i class="icon-plus"></i></button>
            </div>
        </div>

        <div class="task-card-info__tool-item-area card-task-sprint-list">
            <div class="card-task-sprint-list-item childe-hover sprint-finished" v-for="sprint in sprints"
                 @click="() => goToSprint(sprint)">
                <div class="card-task-sprint-list__name-status">
                    <div class="card-task-sprint-list__name-text">
                        {{ sprint.title }}
                    </div>
                    <div class="status_finish status_finish__outline status-no-icon">{{ sprint.status_name }}</div>
                </div>
                <div class="card-task-sprint-list__tool">
                    <div class="card-task-sprint-list__tool-info">
                        <div class="data-block"><i class="icon-calendar"></i>{{ sprint.start_period }} -
                            {{ sprint.end_period }}
                        </div>
                        <div class="data-block"><i class="icon-check-circle"></i>{{ sprint.tasks_done }} из
                            {{ sprint.tasks_count }}
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <v-dialog
            v-model="showHistorySprint"
            persistent
            width="auto"
            transition="dialog-bottom-transition"
            @keydown.esc="showHistorySprint = false"
        >
            <sprint-history
                :task="taskDetail"
                @close-form-modal="showHistorySprint = false"/>
        </v-dialog>
    </div>
</template>

<script>
import {mapGetters} from "vuex";
import SprintHistory from "@/pages/tasks/sprint/components/History";

export default {
    name: "sprints",
    components: {
        SprintHistory
    },
    computed: {
        ...mapGetters({
            taskDetail: 'task/taskDetailResult',
        }),
        sprints: {
            get() {
                return this.taskDetail ? this.taskDetail.sprints : '';
            },
            set(value) {
                this.taskDetail.sprints = value;
            }
        },
    },
    data() {
        return {
            showHistorySprint: false,
        };
    },
    methods: {
        showHistory() {
            this.showHistorySprint = true;
        },
        goToSprint(sprint) {
            this.$router.push({name: 'tasks-sprint-view', params: {id: sprint.id}});
        },
    }
};
</script>

<style scoped>

</style>
