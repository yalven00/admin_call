<script>

    export default {
        extends: require('@/components/abstract/CRUD.vue').default,
        data: () => ({
            paginationLength: 0,
            page: 1,
            items:[],
            totalItems: 0,
        }),
        watch: {
            page: function () {
                this.loadItems();
            }
        },
        mounted() {
            this.loadItems();

            this.$on('item-deleted', (itemId) => {
                this.items = _.filter(this.items, (item) => {
                    return item.id !== itemId;
                });
            });
            this.$on('save-request-end', () => {
                this.loadItems();
            });
        },
        methods: {
            loadItems(...args) {
                if (this.path === ""){
                    console.log('Required path');
                    return;
                }
                this.loading = true;
                let params = {page: this.page};
                axios.get(this.path, {params: Object.assign(params, this.urlParams)})
                    .then(response => {
                        this.items = response.data.data;
                        this.paginationLength = response.data.meta.last_page;
                        this.totalItems = response.data.meta.total;
                    })
                    .catch(error => {
                        if (error.response.status === 403) {
                            bus.$emit('error-alert', 'Ошибка доступа');
                        }
                        else {
                            bus.$emit('error-alert', 'Ошибка при загрузке данных');
                        }
                    })
                    .finally(() => {
                        this.loading = false;
                        let callback = args.shift();
                        if (typeof callback === 'function'){
                            callback();
                        }
                    });
            }
        }
    }
</script>
