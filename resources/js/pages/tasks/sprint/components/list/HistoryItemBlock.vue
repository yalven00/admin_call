<template>
    <div>
        <div class="sprint-info-line" @click="isShowTab = !isShowTab"
             v-bind:class="{ active: isShowTab }">
            <div class="sprint-info-line-left">
                <div class="sprint-info-line__name ">
                    <div class="info-line__name-sprint"><i class="icon-angle-down"></i>{{ sprint.title }}</div>
                </div>
                <div class="status_work__bg status_work status_type">
                    {{ sprint.status_name }}
                </div>

            </div>
            <div class="sprint-info-line-tool">

                <div class="data-block sprint-data"><i class="icon-calendar"></i>{{ startPeriod }} - {{ endPeriod }}
                </div>
                <div class="data-block sprint-long-time"><i class="icon-clock-eight"></i>{{ sprint.duration_name }}
                </div>
                <div class="data-block sprint-target"><i class="icon-story-points"></i>{{ storyPointsFact }} \
                    {{ storyPointsPlan }}
                </div>
                <div class="data-block sprint-task"><i class="icon-check-circle"></i>{{ taskDone }} из {{ taskCount }}
                    <div class="block-load"></div>
                </div>
                <div class="active-user-task__img">
                    <div class="active-user-task__img-item"
                         style="background-image: url('/img/user.jpeg');"></div>
                    <div class="active-user-task__img-item"
                         style="background-image: url('/img/user.jpeg');"></div>
                    <div class="active-user-task__img-item">+9</div>
                </div>
            </div>
        </div>

        <div class="histori-tab-block" v-if="isShowTab">

            <div class="task-name-area ">
                <div class="task-name-area__scroll">
                    <div v-for="task in sprint.taskslist" :data-numbertask="task.id">
                        <TaskNameArea
                            :task="task"
                            :showSubTask="showSubTask"
                            @open-sub-task="openSubTask"
                        />
                    </div>
                </div>
            </div>
            <div class="task-tools-area">
                <div v-for="task in sprint.taskslist" :data-numbertask="task.id">
                    <TaskToolsArea
                        :task="task"
                        :showSubTask="showSubTask"
                    />
                </div>
            </div>
        </div>
    </div>
</template>

<script>
import moment from "moment";
import TaskNameArea from "@/pages/tasks/components/hierarchy/TaskNameArea";
import TaskToolsArea from "@/pages/tasks/components/hierarchy/TaskToolsArea";

export default {
    name: "history-item-block",
    props: {
        sprint: Object,
    },
    components: {
        TaskNameArea,
        TaskToolsArea,
    },
    data() {
        return {
            isShowTab: false,
            showSubTask: {}
        };
    },
    computed: {
        startPeriod: {
            get() {
                if (this.sprint) {
                    return new moment(this.sprint.start_period).format('DD.MM');
                }
                return '';
            },
            set(value) {
                this.sprint.start_period = value;
            }
        },
        endPeriod: {
            get() {
                if (this.sprint) {
                    return new moment(this.sprint.end_period).format('DD.MM');
                }
                return '';
            },
            set(value) {
                this.sprint.end_period = value;
            }
        },
        storyPointsFact: {
            get() {
                return this.sprint ? this.sprint.story_points?.fact : 0;
            },
        },
        storyPointsPlan: {
            get() {
                return this.sprint ? this.sprint.story_points?.plan : 0;
            },
        },
        durationName: {
            get() {
                return this.sprint ? this.sprint.duration_name : '';
            },
        },
        taskCount: {
            get() {
                return this.sprint ? this.sprint.task_count : '';
            },
        },
        taskDone: {
            get() {
                return this.sprint ? this.sprint.task_done : '';
            },
        },
    },
    methods: {
        openSubTask: function (showSubTask) {
            this.showSubTask = showSubTask;
        },
    }
};
</script>

<style scoped>

</style>
