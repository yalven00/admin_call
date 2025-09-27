<template>
    <div>
        <div class="task-card-info__tool-item-name">
            <div class="task-card-info__tool-item-name-left">
                <i class="icon-hierarchy-up icon-label"></i>
                <span class="name-text">Надзадача</span>
                <button class="btn-round" @click="() => isShowModal = true"><i class="icon-sync"></i></button>
            </div>
        </div>

        <TaskCardsInfo
            v-if="parentTask"
            :tasks="[parentTask]"/>

        <v-dialog
            v-model="isShowModal"
            width="auto"
            transition="dialog-bottom-transition"
        >
            <ModalSelectTask
                type="parent-task"
                @select-task="selectTask"
                @close-modal="isShowModal = false"
            />
        </v-dialog>
    </div>
</template>

<script>

import ModalSelectTask from "@/pages/tasks/components/hierarchy/ModalSelectTask";
import TaskCardsInfo from "@/pages/tasks/components/hierarchy/TaskCardsInfo";
import {mapActions, mapGetters} from "vuex";

export default {
    name: "parent-tasks",
    components: {
        ModalSelectTask,
        TaskCardsInfo
    },
    computed: {
        ...mapGetters({
            taskDetail: 'task/taskDetailResult',
        }),
        parentTask: {
            get() {
                return this.taskDetail ? this.taskDetail.parent_task : null;
            },
            set(value) {
                this.taskDetail.parent_task = value;
            }
        },
    },
    data() {
        return {
            isShowModal: false
        };
    },
    props: {
        task: Object,
    },
    methods: {
        ...mapActions({
            setTaskDetail: 'task/setTaskDetail',
        }),
        selectTask: function (task) {
            this.setTaskDetail({
                ...this.taskDetail, ...{
                    parent_task: task,
                    isEditMode: true,
                }
            });

            this.isShowModal = false
        },
    },
};
</script>

<style scoped>

</style>
