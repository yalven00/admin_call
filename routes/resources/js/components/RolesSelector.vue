<template>
    <v-autocomplete
        v-model="selected"
        :items="items"
        :loading="loading"
        multiple
        chips
        deletable-chips
        clearable
        item-value="id"
        label="Роли"
    ></v-autocomplete>
</template>

<script>
    export default {
        props: ['attached'],
        data(){
            return {
                selected: this.attached,
                items: [],
                loading: false,
            }
        },
        created() {
            this.loadPermissions();
        },
        methods: {
            loadPermissions() {
                this.loading = true;
                this.axios.get('roles/list').then(response => {
                    this.items = response.data;
                })
                .finally(() => {
                    if (this.attached) {
                        this.selected = this.attached.map(item => {
                            return item.id;
                        });
                    }
                    this.loading = false;
                });
            },
        },
        watch: {
            attached() {
                this.selected = this.attached;
            },
            selected() {
                this.$emit('changed', this.selected)
            },
        }
    }
</script>
