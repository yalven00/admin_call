<template>
    <div class="container-content add-task task-card-info active-call v-application">
        <div class="content-all-area content-all-area__column ">
            <div class="task-list-block">
                <InfoLine
                    v-show="isShowSaveBtn"
                    @close-form-modal="closeModal"
                    @save-task-click="saveTask"
                />
                <div class="task-card-info__tool-area">
                    <div class="task-card-info__tool">
                        <div class="task-card-info__main">
                            <Breadcrumbs/>
                            <TaskInfoName/>
                            <ParentTasks/>
                            <Files/>
                            <Events/>
                            <Sprints/>
                            <CheckList/>
                            <SubTasks/>
                        </div>

                        <Addiction/>
                    </div>
                    <ContentInfo/>
                </div>
            </div>
        </div>
    </div>
</template>

<script>
import Addiction from "./Addiction";
import InfoLine from "./InfoLine";
import Breadcrumbs from "./Breadcrumbs";
import TaskInfoName from "./TaskInfoName";
import ParentTasks from "./ParentTasks";
import SubTasks from "./SubTasks";
import Files from "./Files";
import Events from "./Events";
import Sprints from "./Sprints";
import CheckList from "./CheckList";
import ContentInfo from "./ContentInfo";
import {mapActions, mapGetters} from "vuex";

export default {
    name: 'task',
    components: {
        ContentInfo,
        ParentTasks,
        Breadcrumbs,
        TaskInfoName,
        Files,
        InfoLine,
        Events,
        Sprints,
        CheckList,
        SubTasks,
        Addiction,
    },
    computed: {
        ...mapGetters({
            taskDetail: 'task/taskDetailResult',
        }),
    },
    data() {
        return {
            isShowSaveBtn: false
        };
    },
    props: {
        task: Object,
    },
    mounted() {

    },
    watch: {
        taskDetail() {
            this.isShowSaveBtn = this.taskDetail?.isEditMode;
        }
    },
    methods: {
        ...mapActions({
            updateTask: 'task/updateTask',
            createTask: 'task/createTask',
            setTaskDetail: 'task/setTaskDetail',
        }),
        closeModal() {
            this.$emit('close-form-modal');
        },
        copyObject(o) {
            return JSON.parse(JSON.stringify(o)); // move to helpers
        },
        async saveTask() {
            await this.setTaskDetail({
                ...this.taskDetail, ...{
                    isEditMode: false,
                }
            });

            if (this.taskDetail && this.taskDetail.id) {
                let task = this.copyObject({
                    ...{
                        taskId: this.taskDetail.id,
                    }, ...this.taskDetail
                });

                await this.updateTask(task);
            } else if(this.taskDetail) {
                let task = this.copyObject(this.taskDetail);
                await this.createTask(task);
            }

            // this.closeModal();
        },
    },
};
</script>
