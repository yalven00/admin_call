<template>
    <div class="container-content add-sprint task-card-info">
        <div class="content-all-area content-all-area__column ">
            <div class="task-list-block">
                <InfoLine
                    @send-work-sprint="saveSprint"
                    @finish-sprint="saveSprint"
                    @close-form-modal="closeModal"
                    @save-sprint-click="saveSprint"
                />
                <div class="task-card-info__tool-area">
                    <div class="task-card-info__tool">
                        <div class="task-card-info__main">
                            <div class="breadcrumbs-row">
                                <v-breadcrumbs :items="breadcrumbsSprint">
                                    <template v-slot:divider>
                                        <v-icon>icon-angle-right</v-icon>
                                    </template>
                                </v-breadcrumbs>
                            </div>
                            <SprintInfoName/>

                            <Events/>
                        </div>

                        <TaskList v-if="sprintDetail"/>

                    </div>

                    <ContentInfo/>
                </div>
            </div>
        </div>
    </div>
</template>

<script>
import {mapActions, mapGetters} from "vuex";
import InfoLine from "./InfoLine";
import ContentInfo from "./ContentInfo";
import Events from "./Events";
import TaskList from "./TaskList";
import SprintInfoName from "./SprintInfoName";

export default {
    name: 'SprintForm',
    components: {
        InfoLine,
        ContentInfo,
        Events,
        TaskList,
        SprintInfoName,
    },
    computed: {
        ...mapGetters({
            sprintDetail: 'task/sprintDetailResult',
        }),
    },
    data() {
        return {
            showFilter: false,
            breadcrumbsSprint: [
                {
                    text: 'Сделать дизайн',
                    disabled: false,
                    href: 'breadcrumbs_dashboard',
                },
                {
                    text: 'Sprint 12-2456',
                    disabled: true,
                    href: 'breadcrumbs_link_1',
                },
            ],
        };
    },
    methods: {
        ...mapActions({
            updateSprint: 'task/updateSprint',
            createSprint: 'task/createSprint',
            getListTasks: 'task/getListTasks',
        }),
        closeModal() {
            this.$emit('close-form-modal');
        },
        copyObject(o) {
            return JSON.parse(JSON.stringify(o)); // todo move to helpers
        },
        async saveSprint() {
            if (this.sprintDetail && this.sprintDetail.id) {
                let sprint = this.copyObject({
                    ...{
                        sprintId: this.sprintDetail.id,
                    }, ...this.sprintDetail
                });

                await this.updateSprint(sprint);
            }  else if(this.sprintDetail) {
                let sprint = this.copyObject(this.sprintDetail);
                await this.createSprint(sprint);
            }

            // this.closeModal();
        },
    },
};
</script>

<style scoped>

</style>
