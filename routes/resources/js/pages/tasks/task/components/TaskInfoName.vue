<template>
    <div class="task-card-info__name task-card-info__name__edit">
        <v-form v-model="valid" ref="form" @submit="saveState">
            <div class="task-card-info__name-text">

                <!--                <v-text-field-->
                <!--                    v-model="titleModel"-->
                <!--                    placeholder="Введите название задачи"-->
                <!--                    class="input-no-border input-title inpt input-error"-->
                <!--                    hide-details-->
                <!--                    @blur="saveState"-->
                <!--                    :rules="titleRules"-->
                <!--                    required-->
                <!--                />-->


                <v-tooltip bottom color="error" v-if="isShowForm">
                    <template v-slot:activator="{ on, attrs }">
                        <v-text-field
                            v-model="titleModel"
                            v-bind="attrs"
                            v-on="on"
                            placeholder="Введите название задачи"
                            :class="'input-no-border input-title '+ (errorTitle ? 'inpt input-error':'')"
                            hide-details
                            @blur="saveState"
                            :rules="titleRules"
                            required
                        />
                        <span v-show="errorTitle" class="input-error-text">{{ errorTitle }}</span>
                    </template>
                    <span>Введите название</span>
                </v-tooltip>
                <span v-else @click="() => editTask()"> {{ title }} </span>
            </div>
            <div class="task-card-info__name-description">
                <div v-if="isShowForm">
                    <v-textarea
                        @click="() => editTask()"
                        v-model="descriptionModel"
                        @blur="saveState"
                        auto-grow
                        rows="1"
                        :class="'input-no-border input-title '+ (errorDescription ? 'inpt input-error':'')"
                        hide-details
                        placeholder="Введите описание задачи. Для начала редактирования нажмите на этот текст"
                        :rules="descriptionRules"
                        required
                    />
                    <span v-show="errorDescription" class="input-error-text">{{ errorDescription }}</span>
                </div>
                <span v-else @click="() => editTask()"> {{ description }} </span>
            </div>
        </v-form>
    </div>
</template>

<script>
import {mapActions, mapGetters} from "vuex";

const has = Object.prototype.hasOwnProperty;

export default {
    name: "task-info-name",
    data() {
        return {
            valid: false,
            titleModel: '',
            descriptionModel: '',
            titleRules: [
                v => !!v || 'Название обязательно',
                v => {
                    if (v > 4 && v <= 255) {
                        return true;
                    }
                    return 'Введите корректное название';
                }
            ],
            descriptionRules: [
                v => !!v || 'Описание обязательно',
                v => {
                    if (v > 1 && v <= 5000) {
                        return true;
                    }
                    return 'Введите корректное описание';
                }
            ],
        };
    },
    mounted() {
    },
    computed: {
        ...mapGetters({
            taskDetail: 'task/taskDetailResult',
            taskErrors: 'task/taskErrors',
        }),
        title: {
            get() {
                return this.taskDetail ? this.taskDetail.title : '';
            },
            set(value) {
                this.taskDetail.title = value;
            }
        },
        description: {
            get() {
                return this.taskDetail ? this.taskDetail.description : '';
            },
            set(value) {
                this.taskDetail.description = value;
            }
        },
        errorTitle: {
            get() {
                return has.call(this.taskErrors, 'title') ? this.taskErrors.title[0] : '';
            }
        },
        errorDescription: {
            get() {
                return has.call(this.taskErrors, 'description') ? this.taskErrors.description[0] : '';
            }
        },
        isShowForm() {
            return !this.taskDetail || (this.taskDetail && this.taskDetail?.isEditMode);
        },
    },
    watch: {
        taskDetail: function () {
            this.titleModel = this.title;
            this.descriptionModel = this.description;

            if (this.taskDetail) {
            }
        },
    },
    methods: {
        ...mapActions({
            setTaskDetail: 'task/setTaskDetail',
        }),
        editTask() {
            if (this.taskDetail && this.taskDetail.permissions && this.taskDetail.permissions.is_edit_task) {
                this.setTaskDetail({
                    ...this.taskDetail, ...{
                        isEditMode: true,
                    }
                });
            }
        },
        saveState() {
            this.setTaskDetail({
                ...this.taskDetail, ...{
                    title: this.titleModel,
                    description: this.descriptionModel,
                    isEditMode: true,
                }
            });
        },
    },
};
</script>

<style scoped>

</style>
