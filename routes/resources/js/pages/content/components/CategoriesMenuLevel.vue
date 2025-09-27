<template>
    <div class="v-list-group__items">
        <v-list-group class="pl-2" :value="true" no-action sub-group v-if="category.childrens">
            <template v-slot:activator>
                <v-list-item class="pl-0" link :to="path + category.id">
                    <v-list-item-title>{{ category.title }}</v-list-item-title>
                </v-list-item>
            </template>

            <menu-level v-for="cat in category.childrens" :key="cat.id" :category="cat" />
            
        </v-list-group>

        <v-list-item class="pl-16" link :to="path + category.id" v-else>
            <v-list-item-title>{{ category.title }}</v-list-item-title>
        </v-list-item>
    </div>
</template>

<script>
export default {
    name: "menu-level",
    props: ['category'],
    data: () => ({
        path: '/documents/',
    }),
    mounted() {
        if (this.$gates.getPermissions().indexOf('pages.*') != -1) {
            this.path = '/content/';
        }
    },
}
</script>