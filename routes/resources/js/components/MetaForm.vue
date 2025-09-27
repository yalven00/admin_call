<template>
    <div>
        <v-text-field :loading="loading" v-model="metaData.title" label="Meta title"></v-text-field>
        <v-text-field :loading="loading" v-model="metaData.keywords" label="Meta keywords"></v-text-field>
        <v-text-field :loading="loading" v-model="metaData.description" label="Meta description"></v-text-field>
    </div>
</template>

<script>
    export default {
        props: ['entityType', 'entityId'],
        data() {
            return {
                metaData: {},
                loading: false,
            }
        },
        watch: {
            metaData() {
                this.$emit('changed-meta', this.metaData);
            }
        },
        mounted() {
            if (this.entityId){
                this.loading = true;
                this.axios.get('meta/' + this.entityType + '/' + this.entityId)
                    .then(response => {
                        this.metaData = response.data;
                    })
                    .finally(() => {
                        this.loading = false;
                    });
            }
        }
    }
</script>