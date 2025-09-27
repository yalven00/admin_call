<template>
    <div>
        <div class="task-card-info__tool-item-name">
            <div class="task-card-info__tool-item-name-left">
                <i class="icon-calendar icon-label"></i>
                <span class="name-text">Мероприятия</span>
                <button class="btn-round" @click="() => addEvent()"><i class="icon-plus"></i></button>
            </div>
            <div class="task-card-info__tool-item-name-right">
                <div class="btn-text"><i class="icon-sort-1"></i>Показать все</div>
            </div>
        </div>

        <ListEvents
            v-if="events"
            :events="events"/>

        <v-dialog
            v-model="showEventAdd"
            persistent
            width="auto"
            transition="dialog-bottom-transition"
            @keydown.esc="showEventAdd = false"
        >
            <event-form
                :task="taskDetail"
                @close-form-modal="showEventAdd = false"/>
        </v-dialog>
    </div>
</template>

<script>

import {mapGetters} from "vuex";
import EventForm from "@/pages/tasks/event/Form";
import ListEvents from "@/pages/tasks/event/List";

export default {
    name: 'task-events',
    components: {
        ListEvents,
        EventForm
    },
    computed: {
        ...mapGetters({
            taskDetail: 'task/taskDetailResult',
        }),
        events: {
            get() {
                return this.taskDetail ? this.taskDetail.events : '';
            },
        },
    },
    data() {
        return {
            showEventAdd: false,
        };
    },
    props: {},
    methods: {
        addEvent() {
            this.showEventAdd = true;
        },
    }
};
</script>

<style scoped>

</style>
