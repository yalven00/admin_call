<template>
    <v-row>
        <v-col v-for="(handler, index) in handlers" :key="index" cols="12" sm="6" md="4" lg="3">
            <v-card :loading="handler.status == 'processing'">
                <v-card-title>
                    {{title(handler.key)}}
                    <v-spacer></v-spacer>

                    <v-menu  bottom left>
                        <template v-slot:activator="{ on, attrs }">
                            <v-btn icon v-bind="attrs" v-on="on">
                                <v-icon>mdi-dots-vertical</v-icon>
                            </v-btn>
                        </template>

                        <v-list>

                            <v-list-item v-if="handler.file_path">
                                <v-list-item-title >
                                    <a :href="'/one-s-api/exchange/download/' + handler.file_path">
                                        Скачать файл
                                    </a>
                                </v-list-item-title>
                            </v-list-item>
                            <v-list-item v-if="handler.file_path" link @click="rehandle(handler.key)">
                                <v-list-item-title>
                                    Повторить обработку
                                </v-list-item-title>
                            </v-list-item>
                        </v-list>
                    </v-menu>
                </v-card-title>
                <v-divider></v-divider>
                <v-list dense>
                    <v-list-item v-if="handler.status">
                        <v-list-item-content>Статус:</v-list-item-content>
                        <v-list-item-content class="align-end">
                            <div>
                                <v-chip :color="statusColor(handler.status)">
                                    {{ handler.status }}
                                </v-chip>
                            </div>
                        </v-list-item-content>
                    </v-list-item>
                    <v-list-item v-if="handler.time">
                        <v-list-item-content>Затраченое время:</v-list-item-content>
                        <v-list-item-content class="align-end">{{ handler.time }} секунд</v-list-item-content>
                    </v-list-item>
                    <v-list-item v-if="handler.time">
                        <v-list-item-content>Дата обработки:</v-list-item-content>
                        <v-list-item-content class="align-end" v-date-time="handler.dateTime"></v-list-item-content>
                    </v-list-item>
                    <v-list-group v-if="handler.tables">
                        <template v-slot:activator>
                            <v-list-item-title>Таблицы</v-list-item-title>
                        </template>
                        <v-list-item v-for="(table, tableIndex) in handler.tables" :key="tableIndex">
                            <v-list-item-content>{{table.name}}</v-list-item-content>
                            <v-list-item-content class="align-end">{{table.size}} строк</v-list-item-content>
                        </v-list-item>
                    </v-list-group>
                </v-list>
            </v-card>
        </v-col>
    </v-row>
</template>

<script>
    export default {
        data: () => ({
            handlers: [],
            isMounted: false
        }),
        mounted(){
            this.isMounted = true;
            this.loadHandlers();
        },
        destroyed() {
            this.isMounted = false;
        },
        methods: {
            loadHandlers(){
                this.axios.get('/exchange/handlers')
                    .then(response => {
                        this.handlers = response.data;
                    })
                    .finally(() => {
                        _.delay(() => {
                            if (this.isMounted){
                                this.loadHandlers();
                            }
                        }, 5000);
                    });
            },
            statusColor(status) {
                if (status === 'completed'){
                    return 'success';
                }
                if (status === 'failed'){
                    return 'error';
                }
                return '';
            },
            title(handlerKey) {
                return Lang.get('app.handlers.title.' + handlerKey)
            },
            rehandle(handlerKey) {
                this.axios.get('/exchange/handlers/' + handlerKey + '/handle' )
                    .then(response => {
                        this.handlers = response.data;
                        bus.$emit('success-alert', `Обработка запущена`);
                    });
            }
        }
    }
</script>
