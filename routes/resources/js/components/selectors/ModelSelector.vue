<template>
    <v-autocomplete
        v-model="selected"
        :items="items"
        :search-input.sync="searchInput"
        :loading="loading"
        :item-text="searchField"
        item-value="id"
        :label="label"
        :no-data-text="noDataText"
        clearable
        :multiple="multiple"
        :chips="multiple"
        :deletable-chips="multiple"
    >
    </v-autocomplete>
</template>

<script>
    export default {
        props: {
            value: {},
            route: {},
            label: {},
            searchField: {
                type: String,
                default: 'name'
            },
            multiple: {
                type: Boolean,
                default: false,
            },
            prefetch: {
                type: Boolean,
                default: false,
            },
        },
        model: {
            prop: "value",
            event: "input"
        },
        data(){
            return {
                selected: null,
                searchInput: null,
                items: [],
                loading: false,
            }
        },
        computed: {
            noDataText() {
                return this.searchInput ? "Ничего не найдено" : "Для поиска начните вводить название";
            }
        },
        mounted() {
            if (this.prefetch) {
               this.fetchAll();
            }
            this.checkValue();
        },
        watch: {
            value() {
                this.checkValue();
            },
            selected() {
                this.$emit('input', this.selected);
            },
            searchInput: _.throttle(function () {
                if (this.searchInput) {
                    this.search();
                }
            }, 1000, { 'leading': false }),
        },
        methods: {
            search() {
                this.loading = true;
                let params = {
                    [this.searchField]: this.searchInput,
                    id: this.value
                };
                this.axios.get(this.route, { params })
                    .then(response => {
                        this.items = response.data.data;
                    })
                    .finally(() => {
                        this.loading = false;
                    });
            },
            checkValue() {
                if (this.value) {
                    this.search();
                    this.selected = this.value;
                }
                else {
                    this.items = [];
                }
            },
            fetchAll() {
                this.loading = true;
                this.axios.get(this.route)
                    .then(response => {
                        this.items = response.data.data;
                    })
                    .finally(() => {
                        this.loading = false;
                    });
            }
        }
    }
</script>
