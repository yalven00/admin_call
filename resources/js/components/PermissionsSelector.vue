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
        label="Привилегии"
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
                this.axios.get('permissions/list').then(response => {
                    if (response.data) {
                        this.items = response.data.map(item => {
                            item.text = Lang.get('app.permission.' + item.text);
                            return item;
                        })
                    }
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
