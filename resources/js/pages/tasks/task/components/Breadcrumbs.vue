<template>
    <div class="breadcrumbs-row">
        <div class="btn__not-bg select_supertask ierarh-list-menu" @click="ierarhList = !ierarhList">
            <i class="icon-hierarchy"></i>
        </div>
        <div class="select_supertask-list" v-bind:class="{ show: ierarhList }">
            <div class="select_supertask-list-title">
                Иерархия задач:
            </div>
            <div class="main-task">
                DLS One <i class="priority_critical icon-priority_critical"></i>
            </div>
            <div class="task-name-area__item" data-numbertask="1">
                <button class="open__subtask" data-parent="1">
                    <i class="icon-priority_low"></i>
                </button>

                <div class="task-item-name">
                    <span class="task-item-name__text">Задача по документообороту</span><i class="priority_high icon-priority_high"></i>
                </div>
            </div>
            <div class="task-parent-area" data-parent="1">
                <div class="task-name-area__item" data-numbertask="10">

                    <div class="task-item-name">
                        <span class="task-item-name__text">Задача по документообороту</span><i class="priority_critical icon-priority_critical"></i>
                    </div>
                </div>
                <div class="task-name-area__item" data-numbertask="11">
                    <button class="open__subtask" data-parent="2">
                        <i class="icon-priority_low"></i>
                    </button>

                    <div class="task-item-name">
                        <span class="task-item-name__text">Задача по документообороту</span><i class="priority_low icon-priority_low"></i>
                    </div>
                </div>
                <div class="task-parent-area" data-parent="2">
                    <div class="task-name-area__item" data-numbertask="12">

                        <div class="task-item-name">
                            <span class="task-item-name__text">Задача по документообороту</span><i class="priority_low icon-priority_low"></i>
                        </div>
                    </div>
                </div>

                <div class="task-name-area__item" data-numbertask="13">
                    <button class="open__subtask" data-parent="3">
                        <i class="icon-priority_low"></i>
                    </button>

                    <div class="task-item-name">
                        <span class="task-item-name__text">Задача по документообороту</span><i class="priority_low icon-priority_low"></i>
                    </div>
                </div>
                <div class="task-parent-area" data-parent="3">
                    <div class="task-name-area__item" data-numbertask="14">

                        <div class="task-item-name">
                            <span class="task-item-name__text">Задача по документообороту</span><i class="priority_low icon-priority_low"></i>
                        </div>
                    </div>
                </div>
            </div>

        </div>

        <v-icon>icon-angle-right</v-icon>
        <v-breadcrumbs :items="breadcrumbs">
            <template v-slot:divider>
                <v-icon>icon-angle-right</v-icon>
            </template>
        </v-breadcrumbs>
    </div>
</template>

<script>
import {mapGetters} from "vuex";

export default {
    name: "breadcrumbs",
    computed: {
        ...mapGetters({
            taskDetail: 'task/taskDetailResult',
        }),
    },
    data() {
        return {
            ierarhList:false,
            breadcrumbs: [
                {
                    text: 'Сделать дизайн',
                    disabled: false,
                    href: 'breadcrumbs_dashboard',
                },
                {
                    text: 'Нарисовать иллюстрации для сайта',
                    disabled: true,
                    href: 'breadcrumbs_link_1',
                },
            ],
        };
    },
};
</script>

<style scoped>

</style>
