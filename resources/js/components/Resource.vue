<template>
    <v-data-table :headers="headers"
                  :items="items"
                  :server-items-length="totalItems"
                  class="elevation-1"
                  :loading="loading"
                  :options.sync="options"
                  ref="dataTable"
                  multi-sort
                  loading-text="Загрузка... Пожалуйста подождите">

        <template v-slot:top>
            <v-toolbar flat color="white">
                <v-toolbar-title>{{title}}</v-toolbar-title>

                <v-spacer></v-spacer>

                <v-dialog :retain-focus="false" v-model="dialog" persistent :max-width="dialogWidth">
                    <template v-slot:activator="{ on }">
                        <v-btn v-if="allowCreate" @click="editedItem = {}" color="primary" class="mr-2" icon large v-on="on">
                            <v-icon>add_circle</v-icon>
                        </v-btn>
                    </template>

                    <v-overlay v-if="loading">
                        <v-progress-circular indeterminate></v-progress-circular>
                    </v-overlay>

                    <item-form :edit-item="editedItem"
                               v-if="dialog"
                               :opened="dialog"
                               :resource-errors="errors"
                               :resource-path="path"
                               :form-data="formData"
                               @save="item => save(item)"
                               @cancel="modalCancel()"></item-form>
                </v-dialog>
            </v-toolbar>
        </template>

        <template v-slot:item.action="{ item }">
            <v-row>
                <div v-for="(action, key) in actions" :key="key">
                    <v-tooltip top>
                        <template v-slot:activator="{ on }">
                            <v-btn v-on="on" icon @click="action.method(item)">
                                <v-icon>{{action.icon}}</v-icon>
                            </v-btn>
                        </template>
                        <span>{{action.tooltip}}</span>
                    </v-tooltip>
                </div>
            </v-row>
        </template>

        <template v-slot:item.sort="data">
            <v-btn style="cursor: move" icon class="sortHandle">
                <v-icon>drag_handle</v-icon>
            </v-btn>
        </template>

        <template v-for="slot in tableSlots" v-slot:[slot]="data">
            <slot v-bind:data="data" :name="slot"></slot>
        </template>


        <template v-slot:no-data>
            <v-btn color="primary" @click="loadItems">Обновить</v-btn>
        </template>
    </v-data-table>
</template>

<script>
    export default {
        extends: require('@/components/abstract/List.vue').default,
        props: {
            tableSlots: { type: Array, default: () => [] },
            formData: { default: () => {} }
        },
        data(){
            return {
                dialog: false,
                headers: [],
                options: {},
                title: "Список элементов",
                dialogWidth: "500px",
                actions: [
                    {
                        tooltip: "Редактировать",
                        icon: 'edit',
                        method: item => this.edit(item)
                    },
                    {
                        tooltip: "Удалить",
                        icon: 'delete',
                        method: item => this.confirmDelete(item)
                    },
                ],
                allowCreate: true
            }
        },
        components: {
            "item-form": require('@/components/abstract/Form.vue').default
        },
        watch: {
            options: {
                handler (val) {
                    if (!this.loading) {
                        this.loadItems();
                    }
                },
                deep: true,
            },
        },
        computed: {
            additionalUrlParams() {
                return {};
            },
            urlParams() {
                const { sortBy, sortDesc, page, itemsPerPage } = this.options;
                let perPage = itemsPerPage === -1 ? 0 : itemsPerPage;
                return Object.assign({
                    page: page,
                    perPage: perPage,
                    sortBy: sortBy,
                    sortDesc: sortDesc
                }, this.additionalUrlParams);
            }
        },
        mounted() {
            this.$on('item-created', () => {
                this.dialog = false;
            });
            this.$on('item-updated', () => {
                this.dialog = false;
            });
        },
        methods: {
            modalCancel() {
                this.dialog = false;
                this.clearEdited();
                this.loadItems();
            },
            edit(item) {
                this.dialog = true;
                this.editedItem = Object.assign({}, item);
            }
        }
    }
</script>
