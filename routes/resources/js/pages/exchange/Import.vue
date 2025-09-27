<template>
    <div>
        <v-card :loading="importLoading">
            <v-card-title>
                Ручной импорт выгрузок
            </v-card-title>

            <v-card-text>
                <v-form ref="form">
                    <v-file-input v-model="files"
                                  small-chips
                                  multiple
                                  show-size
                                  counter
                                  accept="text/xml"
                                  label="Файлы для ипорта"></v-file-input>
                </v-form>
            </v-card-text>

            <v-card-actions>
                <v-btn color="primary darken-1" text @click="send">Отправить</v-btn>
            </v-card-actions>
        </v-card>

        <handlers></handlers>
    </div>
</template>

<script>
    export default {
        data: () => ({
            files: null,
            importLoading: false,
        }),
        components: {
            'handlers': require('./Handlers.vue').default,
        },
        methods: {
            send() {
                let formData = new FormData();
                _.forEach(this.files, function(file, i) {
                    formData.append('files[' + i + ']', file);
                });
                this.importLoading = true;
                this.axios.post('/exchange/import',
                    formData,
                    {
                        headers: {
                            'Content-Type': 'multipart/form-data'
                        }
                    })
                    .then(response => {
                        this.handlers = response.data;
                    })
                    .catch(error => {
                        console.log(error);
                    })
                    .finally(() => {
                        this.importLoading = false;
                    });

            }
        }
    }
</script>