<template>
    <div>
        <v-row>
            <v-col cols="12" sm="6" md="4" lg="3">
                <v-card :loading="loading">
                    <v-card-title class="headline">
                        WSDL

                        <v-spacer></v-spacer>

                        <v-menu left bottom>
                            <template v-slot:activator="{ on }">
                                <v-btn icon v-on="on">
                                    <v-icon>mdi-dots-vertical</v-icon>
                                </v-btn>
                            </template>
                            <v-list>
                                <v-list-item @click="knockIn">
                                    <v-list-item-title>Knock In</v-list-item-title>
                                </v-list-item>
                            </v-list>
                        </v-menu>
                    </v-card-title>

                    <v-divider></v-divider>
                    <v-list v-if="info" dense>
                        <v-list-item>
                            <v-list-item-content>
                                <div>
                                    <v-chip v-if="ready" color="success">Готов к работе</v-chip>
                                    <v-chip v-else color="error">Необходима инициализация</v-chip>
                                </div>
                                <div class="mt-3" v-if="errorMessage">
                                    <v-alert dense outlined type="error">
                                        {{errorMessage}}
                                    </v-alert>
                                </div>
                            </v-list-item-content>
                        </v-list-item>
                    </v-list>

                    <v-card-actions>
                        <v-btn color="primary darken-1" :disabled="loading" text @click="init">
                            Инициализировать
                        </v-btn>
                    </v-card-actions>
                </v-card>
            </v-col>
        </v-row>

    </div>
</template>

<script>
    export default {
        data: () => ({
            info: null,
            loading: false,
            errorMessage: null,
        }),
        computed: {
            ready() {
                return this.info && this.info.isInit;
            }
        },
        mounted() {
            this.loading = true;
            this.axios.get('/wsdl/info')
                .then(response => {
                    this.info = response.data;
                }).finally(() => {
                    this.loading = false;
                });
        },
        methods: {
            init() {
                this.loading = true;
                this.errorMessage = null;
                this.axios.put('/wsdl/init')
                    .then(response => {
                        this.info.isInit = response.data;
                    })
                    .catch(error => {
                        let errorMessage = _.get(error, 'response.data.message');
                        if (errorMessage) {
                            bus.$emit('error-alert', errorMessage);
                            this.errorMessage = errorMessage;
                        }
                    })
                    .finally(() => {
                        this.loading = false;
                    });
            },
            knockIn() {
                this.axios.put('/wsdl/knock')
                    .then(response => {
                        bus.$emit('success-alert', 'Запросы отправлены');
                    });
            }
        }
    }
</script>
