<template>
    <div>
        <div class="task-name-area__item">
            <button @click="() => showSubTasks(task.id)" v-if="task.count_sub_tasks > 0"
                    :class="'btn__not-bg open__subtask ' + (showSubTask[task.id] ? 'active' : '')">
                <i class="icon-priority_low"></i>
            </button>
            <i :class="getClassByType(task.type)"></i>
            <div class="task-item-name">
                <span class="task-item-name__text" @click="() => selectTreeTask(task)">{{ task.title }}</span>
                <span class="task-item-name__rename tooltipe-hover" data-tooltip="rename-task"
                      data-type-tooltipe="bottom"><i class="icon-pen"></i></span>
            </div>
        </div>
        <div class="task-parent-area active" v-if="task.count_sub_tasks > 0 && showSubTask[task.id]">
            <div v-for="stask in task.sub_tasks" :data-numbertask="stask.id">
                <tree-task-name-area
                    :task="stask"
                    :showSubTask="showSubTask"
                    @select-tree-task="selectTreeTask(stask)"
                />
            </div>
        </div>
    </div>
</template>

<script>

export default {
    name: 'tree-task-name-area',
    components: {
    },
    computed: {},
    data() {
        return {
        };
    },
    props: {
        task: Object,
        showSubTask: Object,
    },
    methods: {
        showSubTasks(taskId) {
            this.$set(this.showSubTask, taskId, !this.showSubTask[taskId]);
            this.$emit('open-sub-task', this.showSubTask);
        },
        selectTreeTask(task) {
            this.$emit('select-tree-task', task);
        },
        getClassByType(type) {
            if (type === 1) {
                return 'icon-check-circle task-list__item-type';
            } else if (type === 2) {
                return 'icon-file-check task-list__item-type';
            }
            return '';
        },
    },
};
</script>
