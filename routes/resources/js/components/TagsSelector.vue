<template>
    <v-combobox
        v-model="selected"
        :items="items"
        :search-input.sync="searchInput"
        :loading="loading"
        multiple
        chips
        deletable-chips
        clearable
        item-value="id"
        label="Теги"
        placeholder="Начните вводить для поиска существующего тега"
    ></v-combobox>
</template>

<script>
    export default {
        props: ['attached'],
        data(){
            return {
                selected: this.attached,
                searchInput: null,
                items: this.attached,
                loading: false,
            }
        },
        watch: {
            attached() {
                this.items = this.attached;
                this.selected = this.attached;
            },
            selected() {
                this.$emit('changed', this.selected)
            },
            searchInput: _.throttle(function () {
                if (this.searchInput) {
                    this.loading = true;
                    this.axios.get('tags/search', { params: { text: this.searchInput } })
                        .then(response => {
                            this.items = response.data;
                        })
                        .finally(() => {
                            this.loading = false;
                        });
                }
                this.searchInput
            }, 1000, { 'leading': false })
        }
    }
</script>
