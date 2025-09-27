<template>
    <div>
        <h2 class="mb-2">{{label}}</h2>
        <v-expansion-panels class="mb-6">
            <v-expansion-panel>
                <v-expansion-panel-header>
                    Регулярное расписание
                </v-expansion-panel-header>
                <v-expansion-panel-content>
                    <div v-for="(day, index) in schedules.regular">
                        <v-row>
                            <v-col>
                                <v-text-field  v-model="day.title" label="Описание"></v-text-field>
                            </v-col>
                            <v-col>
                                <v-select :items="weekdays" v-model="day.day_number" label="День"></v-select>
                            </v-col>
                            <v-col>
                                <time-period :time_string="day.work_time"
                                             start-label="Начало работы"
                                             end-label="Конец работы"
                                             @changed="timePeriod => day.work_time = timePeriod"></time-period>
                            </v-col>
                            <v-col>
                                <div class="d-flex flex-row">
                                    <time-period :time_string="day.dinner_time"
                                                 start-label="Начало обеда"
                                                 end-label="Конец обеда"
                                                 @changed="timePeriod => day.dinner_time = timePeriod"></time-period>

                                    <remove-button @confirmed="deleteRow(schedules.regular, index)"/>
                                </div>
                            </v-col>
                        </v-row>
                    </div>
                    <div>
                        <add-button @click="addRegularRow()"/>
                    </div>
                </v-expansion-panel-content>
            </v-expansion-panel>
            <v-expansion-panel>
                <v-expansion-panel-header>
                    Расписание на отдельные дни
                </v-expansion-panel-header>
                <v-expansion-panel-content>
                    <div v-for="(day, index) in schedules.period">
                        <v-row>
                            <v-col>
                                <v-text-field  v-model="day.title" label="Описание"></v-text-field>
                            </v-col>
                            <v-col>
                                <v-select :items="weekdays" v-model="day.day_number" label="День"></v-select>
                            </v-col>
                            <v-col>
                                <date-period :dates="{start: day.start_date, end: day.end_date}"
                                             @changed="dates => {day.start_date = dates.start; day.end_date = dates.end}"></date-period>
                            </v-col>
                            <v-col>
                                <time-period :time_string="day.work_time"
                                             start-label="Начало работы"
                                             end-label="Конец работы"
                                             @changed="timePeriod => day.work_time = timePeriod"></time-period>
                            </v-col>
                            <v-col>
                                <div class="d-flex flex-row">
                                    <time-period :time_string="day.dinner_time"
                                                 start-label="Начало обеда"
                                                 end-label="Конец обеда"
                                                 @changed="timePeriod => day.dinner_time = timePeriod"></time-period>

                                    <remove-button @confirmed="deleteRow(schedules.period, index)"/>
                                </div>
                            </v-col>
                        </v-row>
                    </div>
                    <div>
                        <add-button @click="addPeriodRow()"/>
                    </div>
                </v-expansion-panel-content>
            </v-expansion-panel>
        </v-expansion-panels>
    </div>
</template>

<script>

export default {
    components: {
        'time-period': require('@/components/TimePeriod.vue').default,
        'date-period': require('@/components/DatePeriod.vue').default,
        'add-button': require('@/components/buttons/AddButton.vue').default,
        'remove-button': require('@/components/buttons/RemoveButton.vue').default,
    },
    props: ['schedule_json', 'label'],
    data() {
        let weekdays = [];
        for (let weekDay = 0; weekDay < 7; weekDay++) {
            weekdays.push({
                value: weekDay,
                text: moment().weekday(weekDay).format('dddd')
            })
        }
        return {
            schedules: {},
            schedules_json: '',
            weekdays,
        }
    },
    created() {
        if (this.schedule_json) {
            this.schedules = JSON.parse(this.schedule_json);
        }
        else {
            this.schedules.regular = [];
            this.schedules.period = [];
            this.addRegularRow();
        }
    },
    methods: {
        deleteRow(arr, index) {
            arr.splice(index, 1);
        },
        addRegularRow() {
            this.schedules.regular.push({title: '', day_number: 0, work_time: '-', dinner_time: '-'});
        },
        addPeriodRow() {
            this.schedules.period.push({title: '', day_number: 0, start_date: '', end_date: '', work_time: '-', dinner_time: '-'});
        }
    },
    watch: {
        schedules: {
            handler(){
                this.schedules_json = JSON.stringify(this.schedules);
            },
            deep: true
        },
        schedules_json() {
            this.$emit('changed', this.schedules_json);
        },
    }
}
</script>
