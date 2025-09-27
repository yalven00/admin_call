<template>
    <v-tooltip top>
        <template v-slot:activator="{ on }">
            <v-btn color="primary" fab x-small v-on="on"  v-on:click="$emit('click')">
                <v-icon>add</v-icon>
            </v-btn>
        </template>
        <span>Добавить</span>
    </v-tooltip>
</template>

<script>
    export default {

    }
</script>
