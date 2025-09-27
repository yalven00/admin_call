<template>
    <v-menu v-model="showDatePicker"
            :close-on-content-click="false"
            transition="scale-transition"
            offset-y
            max-width="290px"
            min-width="290px">
        <template v-slot:activator="{ on }">
            <v-text-field
                    v-model="dateFormatted"
                    :label="label"
                    :prepend-icon="prependIcon"
                    v-on="on"></v-text-field>
        </template>
        <v-date-picker locale="ru-ru" :first-day-of-week="1" v-model="vDate" no-title @input="showDatePicker = false"></v-date-picker>
    </v-menu>
</template>

<script>
    export default {
        props: ['date', 'label', 'icon'],
        data(){
            return {
                vDate: this.date,
                showDatePicker: false,
            }
        },
        computed: {
            dateFormatted() {
                return this.vDate ? moment.utc(this.vDate).local().format('DD.MM.YYYY') : null;
            },
            prependIcon() {
                if (this.icon === 'noicon') {
                    return null;
                }
                return this.icon ? this.icon : 'event'
            }
        },
        watch: {
            vDate() {
                this.$emit('changed', this.vDate)
            },
            date() {
                this.vDate = this.date;
            }
        }
    }
</script>
