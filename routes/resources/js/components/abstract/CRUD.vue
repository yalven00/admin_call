<script>
    export default {
        data: () => ({
            editedItem: {},
            defaultItem: {},
            path: "",
            messages: {
                createSuccess: "Запись создана",
                updateSuccess: "Запись обновлена",
                deleteSuccess: "Запись удалена",
            },
            loading: false,
            errors: {}
        }),
        computed: {
            urlParams() {
                return {}
            },
            httpHeaders() {
                return {
                    'Content-Type': 'multipart/form-data'
                };
            }
        },
        mounted() {
            this.$on('save-request-start', () => {
                this.loading = true;
            });
            this.$on('save-request-end', () => {
                this.loading = false;
            });
            _.forEach(['item-created', 'item-updated', 'item-deleted'], event => {
                this.$on(event, data => {
                    this.$emit('changed', data);
                });
            });
        },
        methods: {
            makeFormData(item) {
                let formData = new FormData();
                // здесь лучше реализовать через рекурсию
                _.forOwn(item, (value, key) => {
                    if (_.isObject(value) && value.constructor.name === 'Object') {
                        _.forOwn(value, (subValue, subKey) => {
                            formData.append(key + "_" + subKey, subValue);
                        })
                    }
                    else if (_.isArray(value)){
                        formData.append(key, JSON.stringify(value));
                    }
                    else if (value != null) {
                        formData.append(key, value);
                    }
                });
                return formData;
            },
            create(item) {
                this.$emit('save-request-start');
                this.axios.post(this.path, this.makeFormData(item), {params: this.urlParams, headers: this.httpHeaders })
                    .then(response => {
                        bus.$emit('success-alert', this.messages.createSuccess);
                        this.$emit('item-created', _.merge(response.data, item));
                        this.clearEdited();
                    })
                    .catch(error => {
                        this.handleErrorResponse(error.response)
                    })
                    .finally(() => {
                        this.$emit('save-request-end');
                    });
            },
            update(item) {
                this.$emit('save-request-start');
                let formData = this.makeFormData(item);
                formData.append('_method', 'PUT');
                this.axios.post(this.path + '/' + item.id, formData, {params: this.urlParams, headers: this.httpHeaders})
                    .then(response => {
                        bus.$emit('success-alert', this.messages.updateSuccess);
                        this.$emit('item-updated', _.merge(response.data, item));
                        this.clearEdited();
                    })
                    .catch(error => {
                        this.handleErrorResponse(error.response)
                    })
                    .finally(() => {
                        this.$emit('save-request-end');
                    });
            },
            save(item) {
                if (item.id){
                    this.update(item);
                }
                else {
                    this.create(item);
                }
            },
            confirmDelete(item) {
                bus.$emit('confirm-dialog', {
                    text: 'Вы действительно хотите удалить?',
                    confirmCallback: () => {this.deleteItem(item.id)}
                })
            },
            deleteItem(itemId){
                this.$emit('save-request-start');
                this.axios.delete(this.path + '/' + itemId, {params: this.urlParams, headers: this.httpHeaders })
                    .then(response => {
                        bus.$emit('success-alert', this.messages.deleteSuccess);
                        this.$emit('item-deleted', itemId);
                    })
                    .catch(error => {
                        bus.$emit('error-alert', 'Ошибка')
                    })
                    .finally(() => {
                        this.$emit('save-request-end');
                    });
            },
            clearEdited() {
                this.editedItem = Object.assign({}, this.defaultItem);
                this.errors = {};
            },
            handleErrorResponse(response) {
                if (response.data && response.data.errors) {
                    this.errors = response.data.errors;
                }
            }
        }
    }
</script>
