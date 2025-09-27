<template>

    <div class="task-card-info__name">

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
                            placeholder="Введите название спринта"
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
                <span v-else @click="() => editSprint()"> {{ title }} </span>
            </div>
            <div class="task-card-info__name-description">
                <div v-if="isShowForm">
                    <v-textarea
                        @click="() => editSprint()"
                        v-model="descriptionModel"
                        @blur="saveState"
                        auto-grow
                        rows="1"
                        :class="'input-no-border input-title '+ (errorDescription ? 'inpt input-error':'')"
                        hide-details
                        placeholder="Введите краткое описание спринта. Для начала редактирования нажмите на этот текст"
                        :rules="descriptionRules"
                        required
                    />
                    <span v-show="errorDescription" class="input-error-text">{{ errorDescription }}</span>
                </div>
                <span v-else @click="() => editSprint()"> {{ description }} </span>
            </div>
        </v-form>



<!--        <div class="task-card-info__name-text">Sprint 12-2456</div>-->
<!--        <div class="task-card-info__name-subtext">Это двухнедельный спринт, по которому команда-->
<!--            работает на постоянной основе.-->
<!--        </div>-->


        <div v-if="false" class="task-card-info__name task-card-info__name__edit">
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
                    <span v-else @click="() => editSprint()"> {{ title }} </span>
                </div>
                <div class="task-card-info__name-description">
                    <div v-if="isShowForm">
                        <v-textarea
                            @click="() => editSprint()"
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
                    <span v-else @click="() => editSprint()"> {{ description }} </span>
                </div>
            </v-form>
        </div>

    </div>


</template>

<script>
import {mapActions, mapGetters} from "vuex";

const has = Object.prototype.hasOwnProperty;

export default {
    name: "sprint-info-name",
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
            sprintDetail: 'task/sprintDetailResult',
            sprintErrors: 'task/sprintErrors',
        }),
        title: {
            get() {
                return this.sprintDetail ? this.sprintDetail.title : '';
            },
            set(value) {
                this.sprintDetail.title = value;
            }
        },
        description: {
            get() {
                return this.sprintDetail ? this.sprintDetail.description : '';
            },
            set(value) {
                this.sprintDetail.description = value;
            }
        },
        errorTitle: {
            get() {
                return has.call(this.sprintErrors, 'title') ? this.sprintErrors.title[0] : '';
            }
        },
        errorDescription: {
            get() {
                return has.call(this.sprintErrors, 'description') ? this.sprintErrors.description[0] : '';
            }
        },
        isShowForm() {
            return !this.sprintDetail || (this.sprintDetail && this.sprintDetail?.isEditMode);
        },
    },
    watch: {
        sprintDetail: function () {
            this.titleModel = this.title;
            this.descriptionModel = this.description;
        }
    },
    methods: {
        ...mapActions({
            setSprintDetail: 'task/setSprintDetail',
        }),
        editSprint() {
            if (this.sprintDetail) {
                this.setSprintDetail({
                    ...this.sprintDetail, ...{
                        isEditMode: true,
                    }
                });
            }
        },
        saveState() {
            this.setSprintDetail({
                ...this.sprintDetail, ...{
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
