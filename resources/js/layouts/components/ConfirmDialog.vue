<template>
    <v-dialog v-model="dialog" max-width="350">
        <div v-if="title" class="form-modal-user form-medium">
            <div class="form-user__title">
                <div class="text_online__bold">{{ title }}</div>
            </div>
            <div class="form-user__content content-min-padding">
                <div class="form-text">{{ text }}</div>
            </div>
            <div class="btn-row-form">
                <button @click="() => confirm()" type="button" class="btn btn__blue submit btn__blue-inline">
                    {{ btnYesText }}
                </button>
                <button @click="() => cancel()" class="btn-border">{{ btnNoText }}</button>
            </div>
        </div>
        <v-card v-else>
            <v-card-title class="body-1 justify-center">{{ text }}</v-card-title>
            <v-card-actions class="d-flex justify-center">
                <v-btn color="primary" text @click="() => confirm()">
                    {{ btnYesText }}
                </v-btn>
                <v-btn text @click="() => cancel()">
                    {{ btnNoText }}
                </v-btn>
            </v-card-actions>
        </v-card>
    </v-dialog>
</template>

<script>
export default {
    data: () => ({
        dialog: false,
        text: '',
        title: '',
        btnYesText: 'Да',
        btnNoText: 'Нет',
        confirmCallback: () => {
        }
    }),
    mounted() {
        bus.$on('confirm-dialog', (data) => {
            this.text = data.text;
            this.title = data?.title || '';
            this.btnYesText = data?.btnYesText || this.btnYesText;
            this.btnNoText = data?.btnNoText || this.btnNoText;
            this.dialog = true;
            this.confirmCallback = data.confirmCallback;
        });
    },
    methods: {
        confirm() {
            this.dialog = false;
            this.confirmCallback();
        },
        cancel() {
            this.dialog = false;
        }
    }
};
</script>
