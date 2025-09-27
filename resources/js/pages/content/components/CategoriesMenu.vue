<template>
    <v-list-group :value="true" prepend-icon="assignment">
        <template v-slot:activator>
            <v-list-item-title>База знаний</v-list-item-title>
        </template>

        <menu-level v-for="category in categories" :key="category.id" :category="category" />

        <!--<v-list-group :value="true" no-action sub-group>
            <template v-slot:activator>
                <v-list-item-content>
                <v-list-item-title>Admin</v-list-item-title>
                </v-list-item-content>
            </template>

                <v-list-item
                    link
                >
                    <v-list-item-title >test</v-list-item-title>

                    <v-list-item-icon>
                    <v-icon v-text="icon"></v-icon>
                    </v-list-item-icon>
                </v-list-item>
                <v-list-item
                    link
                >
                    <v-list-item-title >test</v-list-item-title>

                    <v-list-item-icon>
                    <v-icon v-text="icon"></v-icon>
                    </v-list-item-icon>
                </v-list-item>
                <v-list-group
                no-action
                sub-group
                >
                <template v-slot:activator>
                    <v-list-item-content>
                    <v-list-item-title>Actions2</v-list-item-title>
                    </v-list-item-content>
                </template>

                <v-list-item
                    link
                >
                    <v-list-item-title >test</v-list-item-title>

                    <v-list-item-icon>
                    <v-icon v-text="icon"></v-icon>
                    </v-list-item-icon>
                </v-list-item>
                <v-list-item
                    link
                >
                    <v-list-item-title >test</v-list-item-title>

                    <v-list-item-icon>
                    <v-icon v-text="icon"></v-icon>
                    </v-list-item-icon>
                </v-list-item>
                </v-list-group>
            </v-list-group>

            <v-list-group
            no-action
            sub-group
            >
            <template v-slot:activator>
                <v-list-item-content>
                <v-list-item-title>Actions</v-list-item-title>
                </v-list-item-content>
            </template>

            <v-list-item
                v-for="([title, icon], i) in cruds"
                :key="i"
                link
            >
                <v-list-item-title v-text="title"></v-list-item-title>

                <v-list-item-icon>
                <v-icon v-text="icon"></v-icon>
                </v-list-item-icon>
            </v-list-item>
            </v-list-group>
        </v-list-group>-->
    </v-list-group>
</template>

<script>
export default {
    data: () => ({
        categories: {},
    }),
    components: {
        'menu-level': require('./CategoriesMenuLevel.vue').default,
    },
    mounted() {
        this.axios.get('/content/tree')
            .then(response => {
                this.categories = response.data;
            })
            .finally(() => {
            });
    },
}
</script>