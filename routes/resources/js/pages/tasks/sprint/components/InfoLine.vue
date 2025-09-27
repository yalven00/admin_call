<template>
    <div class="task-card-info-line sprint-info-line">
        <div class="task-card-info-line-line-left">
            <button v-if="isShowSaveBtn" @click="() => saveBtn()"
                    class="btn btn__blue btn__blue-inline finished-sprint">Сохранить
            </button>

            <button v-if="isShowSendWorkBtn" @click="() => sendWork()"
                    class="btn btn__blue btn__blue-inline finished-sprint">Отправить в работу
            </button>
            <button v-if="isShowInWorkBtn" @click="() => finish()"
                    class="btn btn__blue btn__blue-inline finished-sprint">Завершить
            </button>

            <div class="status_work__bg status_work status_type">
                {{ statusName }}
            </div>

            <div class="data-block sprint-data"><i class="icon-calendar"></i>{{ startPeriod }} - {{ endPeriod }}</div>
            <div class="data-block sprint-long-time"><i class="icon-clock-eight"></i>{{ durationName }}</div>
            <div class="data-block sprint-target"><i class="icon-story-points"></i>{{ storyPointsFact }} \
                {{ storyPointsPlan }}
            </div>
            <div class="data-block sprint-task" v-if="taskCount">
                <i class="icon-check-circle"></i>{{ taskCount }} из {{ taskDone }}
                <div class="block-load"></div>
            </div>

            <div class="active-user-task__img">
                <div class="active-user-task__img-item" style="background-image: url('/img/user.jpeg');"></div>
                <div class="active-user-task__img-item" style="background-image: url('/img/user.jpeg');"></div>
                <div class="active-user-task__img-item">+9</div>
            </div>
        </div>
        <div class="sprint-info-line-tool">
            <div class="btn__not-bg btn-active-menu"><i class="icon-ellipsis-v"></i>
                <ul class="chat_cart__active_menu">
                    <li class="chat_cart__active_menu__item"><i class="icon-bell-slash notifications-icon"></i>Выключить
                        звук
                    </li>
                </ul>
            </div>
            <div class="btn__not-bg" @click="() => closeModal()"><i class="icon-times"></i></div>
        </div>
    </div>
</template>

<script>

import {mapActions, mapGetters} from "vuex";
import {
    SPRINT_STATUS_NEW,
    SPRINT_STATUS_IN_WORK,
    SPRINT_STATUS_DONE,
} from "@/store/modules/task/consts";
import moment from "moment";

import {TaskService} from "@/services/Task.service";

export default {
    name: 'sprint-info-line',
    components: {},
    computed: {
        ...mapGetters({
            sprintDetail: 'task/sprintDetailResult',
        }),
        statusName: {
            get() {
                return this.sprintDetail ? this.sprintDetail.status_name : '';
            },
        },
        startPeriod() {
            if (this.sprintDetail) {
                return new moment(this.sprintDetail.start_period).format('DD.MM');
            }
            return '';
        },
        endPeriod() {
            if (this.sprintDetail) {
                return new moment(this.sprintDetail.end_period).format('DD.MM');
            }
            return '';
        },
        storyPointsFact() {
            return this.sprintDetail ? this.sprintDetail.story_points?.fact : 0;
        },
        storyPointsPlan() {
            return this.sprintDetail ? this.sprintDetail.story_points?.plan : 0;
        },
        durationName() {
            return this.sprintDetail ? this.sprintDetail.duration_name : '';
        },
        taskCount() {
            return this.sprintDetail ? this.sprintDetail.task_count : '';
        },
        taskDone() {
            return this.sprintDetail ? this.sprintDetail.task_done : '';
        },
        isShowSendWorkBtn() {
            return this.sprintDetail && this.sprintDetail.status === SPRINT_STATUS_NEW;
        },
        isShowInWorkBtn() {
            return this.sprintDetail && this.sprintDetail.status === SPRINT_STATUS_IN_WORK;
        },
        isShowSaveBtn() {
            return this.sprintDetail && this.sprintDetail?.isEditMode === true;
        },
        isUnfinishedTasks() {
            return this.taskCount !== this.taskDone;
        },
    },
    data() {
        return {};
    },
    methods: {
        ...mapActions({
            updateSprint: 'task/updateSprint',
            finishSprint: 'task/finishSprint',
            setSprintDetail: 'task/setSprintDetail',
        }),
        closeModal() {
            this.$emit('close-form-modal');
        },
        sendWork() {
            bus.$emit('confirm-dialog', {
                title: 'Отправить спринт в работу?',
                text: 'Отправить спринт в работу?',
                confirmCallback: async () => {
                    let sprint = {
                        sprintId: this.sprintDetail.id,
                        status: SPRINT_STATUS_IN_WORK,
                    };

                    await this.updateSprint(sprint).then(result=> {
                        this.setSprintDetail(result);
                    });
                }
            });

            // this.$emit('send-work-sprint');
        },
        saveBtn() {
            this.$emit('save-sprint-click');
        },
        finish() {
            const title = this.isUnfinishedTasks ? 'В спринте остались незавершенные задачи' : 'Завершить спринт?';
            const text = this.isUnfinishedTasks ? 'Перенести их при переходе в следующий спринт?' :
                'Вы перейдете к редактированию нового спринта';
            const btnYesText = this.isUnfinishedTasks ? 'Завершить и перенести' : 'Завершить';

            bus.$emit('confirm-dialog', {
                title: title,
                text: text,
                btnYesText: btnYesText,
                btnNoText: 'Отмена',
                confirmCallback: () => {
                    let sprint = {
                        sprintId: this.sprintDetail.id,
                    };

                    this.finishSprint(sprint).then(result => {
                        this.$router.push({name: 'tasks-sprint-view', params: {id: result.id}});
                    });

                    // await TaskService.finishSprint(this.sprintDetail.id).then(result => {
                    //     this.$router.push({name: 'tasks-sprint-view', params: {id: result.id}});
                    // });
                }
            });
            // this.$emit('finish-sprint');
        },
    },
};
</script>

<style scoped>

</style>
