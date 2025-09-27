<template>
    <div class="sprint-info-line">
        <div class="sprint-info-line-left">
            <div :class="'sprint-info-line__name btn-active-menu ' + (isShowSprintsMenu ? 'active' : '') ">
                <div class="info-line__name-sprint" @click="() => isShowSprintsMenu = !isShowSprintsMenu">
                    <i class="sprint icon-sprint"></i>{{ title }}
                    <i class="icon-angle-down"></i></div>
                <div class="dropdown-block">
                    <div class="dropdown-block__item" v-for="sprint in sprintList" :data-numbersprint="sprint.id"
                         @click="() => viewSprint(sprint)">
                        {{ sprint.title }} <span :class="'status-sprint  ' + getClassByStatusSprint(sprint.status)">{{
                            sprint.status_name
                        }}</span>
                    </div>
                </div>
            </div>

            <div class="status_work__bg status_work status_type">
                {{ statusName }}
            </div>
            <div class="data-block sprint-data"><i class="icon-calendar"></i>{{ startPeriod }} - {{ endPeriod }}</div>
            <div class="data-block sprint-long-time"><i class="icon-clock-eight"></i>{{ durationName }}</div>
            <div class="data-block sprint-target">
                <i class="icon-story-points"></i>{{ storyPointsFact }} \ {{ storyPointsPlan }}
            </div>
            <div class="data-block sprint-task" v-if="taskCount">
                <i class="icon-check-circle"></i>{{ taskCount }} из {{ taskDone }}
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
        <div class="sprint-info-line-tool">
            <div class="blue_button_text"  @click="() => goToSprint()"><i class="icon-transition"></i>перейти в спринт</div>
        </div>

    </div>
</template>

<script>

import {mapActions, mapGetters} from 'vuex';
import moment from "moment/moment";

export default {
    mounted() {
        this.loadData();
    },
    data() {
        return {
            isShowSprintsMenu: false
        };
    },
    computed: {
        ...mapGetters({
            sprintDetail: 'task/sprintDetailResult',
            sprintDetailRequest: 'task/sprintDetailRequest',
            sprintList: 'task/sprintListResult',
            sprintListRequest: 'task/sprintListRequest',
        }),
        title: {
            get() {
                return this.sprintDetail ? this.sprintDetail.title : '';
            },
            set(value) {
                this.sprintDetail.title = value;
            }
        },
        statusName: {
            get() {
                return this.sprintDetail ? this.sprintDetail.status_name : '';
            },
            set(value) {
                this.sprintDetail.status_name = value;
            }
        },
        startPeriod: {
            get() {
                if (this.sprintDetail) {
                    return new moment(this.sprintDetail.start_period).format('DD.MM');
                }
                return '';
            },
            set(value) {
                this.sprintDetail.start_period = value;
            }
        },
        endPeriod: {
            get() {
                if (this.sprintDetail) {
                    return new moment(this.sprintDetail.end_period).format('DD.MM');
                }
                return '';
            },
            set(value) {
                this.sprintDetail.end_period = value;
            }
        },
        storyPointsFact: {
            get() {
                return this.sprintDetail ? this.sprintDetail.story_points?.fact : 0;
            },
        },
        storyPointsPlan: {
            get() {
                return this.sprintDetail ? this.sprintDetail.story_points?.plan : 0;
            },
        },
        durationName: {
            get() {
                return this.sprintDetail ? this.sprintDetail.duration_name : '';
            },
        },
        taskCount: {
            get() {
                return this.sprintDetail ? this.sprintDetail.task_count : '';
            },
        },
        taskDone: {
            get() {
                return this.sprintDetail ? this.sprintDetail.task_done : '';
            },
        },
    },
    watch: {},
    methods: {
        ...mapActions({
            getSprintList: 'task/getSprintList',
        }),
        loadData: function () {
            this.getSprintList({
                page: this.page,
            });
        },
        viewSprint(sprint) {
            this.$router.push({name: 'tasks-sprint', params: {id: sprint.id}});
            this.isShowSprintsMenu = false;

            this.$emit('show-sprint', sprint);
        },
        goToSprint() {
            this.$router.push({name: 'tasks-sprint-view', params: {id: this.sprintDetail.id}});
        },
        getClassByStatusSprint: function (status) {
            if (status === 2) {
                return 'status_new';
            } else if (status === 3) {
                return 'status_work';
            } else if (status === 4) {
                return 'status_finish';
            }
            return '';
        },
    },
};
</script>
