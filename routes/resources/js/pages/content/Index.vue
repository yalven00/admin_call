<template>
    <div>
        <category-toolbar :category-id="category"></category-toolbar>

        <v-row>
            <v-col cols="12" sm="9">
                <pages-resource :category="category" :table-slots="tableSlots">
                    <template v-slot:item.visible="{ data }">
                        <v-switch color="primary"
                                  :disabled="loadingItem == data.item.id"
                                  :loading="loadingItem == data.item.id"
                                  v-model="data.item.visible"
                                  @change="() => toggleVisible(data.item)"></v-switch>
                    </template>
                    <template v-slot:item.created_at="{ data }">
                        <span v-date-time="data.item.created_at"></span>
                    </template>
                    <template v-slot:item.updated_at="{ data }">
                        <span v-date-time="data.item.updated_at"></span>
                    </template>
                </pages-resource>
            </v-col>
            <v-col cols="12" sm="3">
                <categories-list :parent-category="category"></categories-list>
            </v-col>
        </v-row>
    </div>
</template>

<script>
    export default {
        data() {
            return {
                loadingItem: null,
                tableSlots: ['item.visible', 'item.created_at', 'item.updated_at'],
                category: this.$route.params.category ? this.$route.params.category : 0
            };
        },
        components: {
            'pages-resource': require('./components/PageResource.vue').default,
            'categories-list': require('./components/CategoriesList.vue').default,
            'category-toolbar': require('./components/CategoryToolbar.vue').default,
        },
        beforeRouteUpdate (to, from, next) {
            this.category = to.params.category ? to.params.category : 0;
            next();
        },
        methods: {
            toggleVisible(item){
                this.loadingItem = item.id;
                this.axios.put('pages/' + item.id + '/visible')
                    .catch(error => {
                        console.log(error);
                        bus.$emit('error-alert', 'Ошибка');
                    })
                    .finally(() => {
                        this.loadingItem = null;
                    });
            },
        }
    }
</script>
