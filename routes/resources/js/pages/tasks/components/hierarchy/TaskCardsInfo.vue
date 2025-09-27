<template>
    <div class="task-card-info__tool-item-area">
        <div class="subtask-item" v-for="task in tasks">
            <div class="subtask-item-left">
                <i class="icon-file-check task-list__item-type"></i>
                <div class="subtask-item-name">
                    <div class="subtask-item-name-text" @click="() => viewTask(task)">{{ task.title }}</div>
                </div>
                <div class="status_new__bg status_new status-label">
                    <i class="icon-plus"></i>{{ task.status_name }}
                </div>
            </div>
            <div class="subtask-item-right">
                <div class="active-user-task__img">
                    <div class="active-user-task__img-item" style="background-image: url('/img/user.jpeg');"></div>
                </div>
                <div class="child-task"><i class="icon-hierarchy"></i>{{ task.count_sub_tasks }}</div>
                <div class="task-file"><i class="icon-paperclip"></i>{{ task.count_files }}</div>
            </div>
        </div>


        <!--        <div class="subtask-item">-->
        <!--            <div class="subtask-item-left">-->
        <!--                <i class="icon-file-check task-list__item-type"></i>-->
        <!--                <div class="subtask-item-name">-->
        <!--                    <div class="subtask-item-name-text">Создать дизайн</div>-->
        <!--                </div>-->
        <!--                <div class="status_new__bg status_new status-label">-->
        <!--                    <i class="icon-plus"></i>в очереди-->
        <!--                </div>-->
        <!--            </div>-->
        <!--            <div class="subtask-item-right">-->
        <!--                <div class="active-user-task__img">-->
        <!--                    <div class="active-user-task__img-item" style="background-image: url('/img/user.jpeg');"></div>-->
        <!--                </div>-->
        <!--                <div class="child-task"><i class="icon-hierarchy"></i>1</div>-->
        <!--                <div class="task-file"><i class="icon-paperclip"></i>1</div>-->
        <!--            </div>-->
        <!--        </div>-->
        <!--        <div class="more-btn-width">Еще 4 подзадачи</div>-->
    </div>
</template>

<script>
export default {
    name: "task-card-info",
    props: {
        tasks: Array
    },
    methods: {
        viewTask(task) {
            this.$router.push({name: 'task-view', params: {id: task.id, slug: task.slug}});
        },
    }
};
</script>

<style scoped>

</style>
