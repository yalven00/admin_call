<template>
    <div>
        <div class="task-card-info__tool-item-name">
            <div class="task-card-info__tool-item-name-left">
                <i class="icon-check-square icon-label"></i>
                <span class="name-text">Чек-лист</span>
                <button class="btn-round" @click="() => add()"><i class="icon-plus"></i></button>
            </div>
        </div>
        <div class="task-card-info__tool-item-area checkbox-list">
            <v-checkbox
                v-for="(item, index) in checklist"
                on-icon="icon-active-yes"
                off-icon="icon-stop-video"
                hide-details
                :v-model="item.is_checked"
                :key="index"
                :true-value="1"
                :false-value="0"
            >
                <template v-slot:label>
                    {{ item.name }} <span class="btn__not-bg del-checbox" @click="() => remove(item)"><i
                    class='icon-trash-alt'></i></span>
                </template>
            </v-checkbox>
        </div>
    </div>
</template>

<script>
import {mapActions, mapGetters} from "vuex";
export default {
    name: "check-list",
    computed: {
        ...mapGetters({
            taskDetail: 'task/taskDetailResult',
        }),
        checklist: {
            get() {
                return this.taskDetail ? this.taskDetail.checklist : '';
            },
            set(value) {
                this.taskDetail.checklist = value;
            }
        },
    },
    data() {
        return {};
    },
    methods: {
        ...mapActions({
            setTaskDetail: 'task/setTaskDetail',
        }),
        remove(item) {

        },
        add() {
            let checklist = this.taskDetail.checklist || [];

            checklist.push({
                id: null,
                name: 'test',
                is_checked: 1,
            });

            this.setTaskDetail({
                ...this.taskDetail, ...{
                    checklist: checklist,
                }
            });
        },
    },
};
</script>

<style scoped>

</style>
