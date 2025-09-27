<template>
    <v-sheet>
        <v-btn color="primary darken-1" @click="refresh">Обновить привилегии</v-btn>
    </v-sheet>
</template>

<script>
    export default {
        extends: require('@/components/abstract/Settings.vue').default,
        methods: {
            refresh() {
                this.axios.get('permissions/refresh').then(response => {
                    bus.$emit('success-alert', 'Список привилегий обновлен');
                })
                .catch(error => {
                    bus.$emit('error-alert', 'Ошибка обновления');
                })
            }
        }
    }
</script>
