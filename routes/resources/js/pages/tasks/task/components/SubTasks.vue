<template>
    <div>
        <div class="task-card-info__tool-item-name">
            <div class="task-card-info__tool-item-name-left">
                <i class="icon-hierarchy icon-label"></i>
                <span class="name-text">Подзадачи</span>
                <button class="btn-round" @click="() => isShowModal = true"><i class="icon-plus"></i></button>
            </div>
            <div class="task-card-info__tool-item-name-right">
                <div class="btn-text"><i class="icon-sort-1"></i>Показать все</div>
            </div>
        </div>

        <TaskCardsInfo
            v-if="selectSubTasks"
            :tasks="selectSubTasks"/>

        <v-dialog
            v-model="isShowModal"
            width="auto"
            transition="dialog-bottom-transition"
        >
            <ModalSelectTask
                type="sub-task"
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
    name: "sub-tasks",
    components: {
        ModalSelectTask,
        TaskCardsInfo
    },
    computed: {
        ...mapGetters({
            taskDetail: 'task/taskDetailResult',
        }),
        selectSubTasks: {
            get() {
                return this.taskDetail ? this.taskDetail.sub_tasks : [];
            },
            set(value) {
                this.taskDetail.sub_tasks = value;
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
            let subTasks = this.taskDetail.sub_tasks || [];
            subTasks.push(task);

            this.setTaskDetail({
                ...this.taskDetail, ...{
                    sub_tasks: subTasks,
                    isEditMode: true,
                }
            });
        },
    },
};
</script>

<style scoped>

</style>
