<template>
    <v-tooltip top>
        <template v-slot:activator="{ on }">
            <v-btn color="primary" x-small fab v-on="on"  v-on:click.stop="click">
                <v-icon>remove</v-icon>
            </v-btn>
        </template>
        <span>Удалить</span>
    </v-tooltip>
</template>

<script>
    export default {
        methods: {
            click() {
                bus.$emit('confirm-dialog', {
                    text: 'Вы действительно хотите удалить?',
                    confirmCallback: () => {
                        this.$emit('confirmed')
                    }
                })
            }
        }
    }
</script>
