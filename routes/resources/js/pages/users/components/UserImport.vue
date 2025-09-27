<template>
    <v-dialog v-model="dialog" width="400">
        <template v-slot:activator="{ on }">
            <button class="btn__not-bg-color" v-on="on"><i class="icon-file-import"></i></button>
        </template>

        <v-card>
            <v-card-title>
                <span class="headline">Импорт пользователей</span>
            </v-card-title>
            
            <v-card-text class="mt-4">
                <v-form ref="form">
                    <v-file-input v-model="file" label="Файл"></v-file-input>
                </v-form>
            </v-card-text>

            <v-card-actions>
                <a href="/dls_users.xlsx" target="_blank" justify="start">пример файла</a>
                <v-spacer></v-spacer>
                <v-btn color="primary darken-1" text @click="dialog = false">Отмена</v-btn>
                <v-btn color="primary darken-1" text @click="save">Сохранить</v-btn>
            </v-card-actions>
        </v-card>
    </v-dialog>
</template>

<script>
export default {
    data: () => ({
        dialog: false,
        file: null,
    }),
    methods: {
        save() {
            if (this.file) {
                let formData = new FormData();
                formData.append('file', this.file);
                this.$api.user.importUsers(formData).then(response => {
                    if (response.data?.sucess) {
                        bus.$emit('success-alert', 'Импорт закончен успешно');
                    } else if (response.data?.error) {
                        bus.$emit('error-alert', 'Ошибка импорта: ' + response.data.error);
                    }
                    this.dialog = false;
                });
            }
            bus.$emit('error-alert', 'Нет файла для импорта')
        },
    },
}
</script>
