<template>
    <v-snackbar v-model="snackbar" :color="color" :timeout="7000" top>
        {{ text }}
        <v-btn @click="snackbar = false" icon>
            <v-icon>close</v-icon>
        </v-btn>
    </v-snackbar>
</template>

<script>
    export default {
        data: () => ({
            snackbar: false,
            color: '',
            text: ''
        }),
        mounted(){
            let component = this;
            bus.$on('error-alert', function (text) {
                component.color = 'error';
                component.text = text;
                component.snackbar = true;
            });
            bus.$on('success-alert', function (text) {
                component.color = 'success';
                component.text = text;
                component.snackbar = true;
            });
        }
    }
</script>