<template>
    <div class="d-flex flex-row">
        <date-picker :date="startDate"
                     icon="noicon"
                     locale="ru-ru"
                     :first-day-of-week="1"
                     label="Начало периода" @changed="date => startDate = date"></date-picker>
        <date-picker :date="endDate"
                     icon="mdi-minus"
                     locale="ru-ru"
                     :first-day-of-week="1"
                     label="Конец периода" @changed="date => endDate = date">
        </date-picker>
    </div>
</template>

<script>
    export default {
        components: {
            'date-picker': require('@/components/DatePicker.vue').default,
        },
        props: ['dates'],
        data() {
            return {
                startDate: this.dates && this.dates.start ? this.dates.start : null,
                endDate: this.dates && this.dates.end ? this.dates.end : null,
            }
        },
        watch: {
            startDate() {
                this.changedDates();
            },
            endDate() {
                this.changedDates();
            }
        },
        methods: {
            changedDates() {
                this.$emit('changed', {
                    start: this.startDate,
                    end: this.endDate,
                });
            }
        }
    }
</script>
