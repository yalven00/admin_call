<template>
    <v-list three-line>
        <v-list-item v-for="item in items" :key="item.id" link :to="'/document/' + item.id">
            <v-list-item-content>
                <v-list-item-subtitle v-html="item.title"></v-list-item-subtitle>
            </v-list-item-content>
        </v-list-item>
        <!--<v-list-group v-for="item in items" :key="item.id" no-action>
            <template v-slot:activator>
                <v-list-item-content>
                    <v-list-item-title v-html="item.title"></v-list-item-title>
                </v-list-item-content>
            </template>
            <v-list-item>
                <v-list-item-content>
                    <v-list-item-subtitle v-html="item.content"></v-list-item-subtitle>
                </v-list-item-content>
            </v-list-item>
        </v-list-group>-->
    </v-list>
</template>

<script>
export default {
    data: () => ({
        items: [],
        category: 0,
    }),
    beforeRouteUpdate (to, from, next) {
        this.category = to.params.category ? to.params.category : 0;
        next();
    },
    watch: {
        category() {
            this.loadItems();
        },
    },
    mounted() {
        this.category = this.$route.params.category ? this.$route.params.category : 0;
    },
    methods: {
        loadItems() {
            this.axios.get('/content/list?category=' + this.category)
                .then(response => {
                    console.log(response.data);
                    this.items = response.data;
                })
                .finally(() => {
                });
        },
    },
}
</script>
