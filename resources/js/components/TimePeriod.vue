<template>
    <div class="d-flex flex-row">
        <v-menu
            :nudge-right="40"
            transition="scale-transition"
            :close-on-content-click="false"
        >
            <template v-slot:activator="{ on, attrs }">
                <v-text-field
                    class="mr-1"
                    v-model="timeArray[0]"
                    :label="startLabel ? startLabel : 'Начало периода'"
                    readonly
                    v-bind="attrs"
                    v-on="on"
                ></v-text-field>
            </template>
            <v-time-picker v-model="timeArray[0]" format="24hr" label="Начало периода" ></v-time-picker>
            <v-spacer></v-spacer>
            <v-btn block color="primary" @click="setHoliday">Выходной</v-btn>
        </v-menu>
        <v-menu
            :nudge-right="40"
            transition="scale-transition"
            :close-on-content-click="false"
        >
            <template v-slot:activator="{ on, attrs }">
                <v-text-field
                    v-model="timeArray[1]"
                    :label="endLabel ? endLabel : 'Конец периода'"
                    readonly
                    v-bind="attrs"
                    v-on="on"
                ></v-text-field>
            </template>
            <v-time-picker v-model="timeArray[1]" format="24hr" label="Конец периода" ></v-time-picker>
            <v-spacer></v-spacer>
            <v-btn block color="primary" @click="setHoliday">Выходной</v-btn>
        </v-menu>
    </div>
</template>

<script>
export default {
    props: ['time_string', 'startLabel', 'endLabel'],

    data() {
        let timeArray = this.time_string.split("-");
        if (timeArray.length < 2) {
            timeArray = ['', '']
        }
        return {
            timeArray,
        }
    },
    watch: {
        timeArray() {
            if (this.timeArray[0] === '' && this.timeArray[1] === '') {
                this.$emit('changed', 'holiday');
            }
            else {
                this.$emit('changed', this.timeArray[0] + '-' + this.timeArray[1]);
            }
        },
    },
    methods: {
        setHoliday() {
            this.timeArray = ['', ''];
        }
    }
}
</script>
