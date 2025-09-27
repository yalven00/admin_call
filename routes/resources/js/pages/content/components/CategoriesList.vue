<template>
    <v-card :loading="loading">
        <v-card-title>
            <span class="headline">Категории</span>
            <div class="flex-grow-1"></div>

            <v-dialog v-model="dialog" max-width="500px">
                <template v-slot:activator="{ on }">
                    <v-btn color="primary" icon large v-on="on">
                        <v-icon>add_circle</v-icon>
                    </v-btn>
                </template>

                <category-form :edit-item="editedItem" @save="item => save(item)" @cancel="modalCancel()"></category-form>
            </v-dialog>
        </v-card-title>

        <v-divider></v-divider>

        <v-list v-if="items.length" nav>
            <v-list-item-group color="primary">
                <v-list-item link :to="'/content/' + item.id" v-for="item in items" :key="item.id">
                    <v-list-item-content>
                        {{item.title}}
                    </v-list-item-content>
                </v-list-item>
            </v-list-item-group>
        </v-list>

        <div v-if="paginationLength > 1" class="text-center pb-4">
            <v-pagination v-model="page" :length="paginationLength" total-visible="10"></v-pagination>
        </div>
    </v-card>
</template>

<script>
    export default {
        extends: require('@/components/abstract/List.vue').default,
        props: ['parentCategory'],
        data() {
            return {
                path: "/pages/categories",
                messages: {
                    createSuccess: "Категория создана",
                },
                dialog: false,
            }
        },
        watch: {
            parentCategory() {
                this.loadItems();
            }
        },
        computed: {
            urlParams() {
                return {category: this.parentCategory};
            }
        },
        components: {
            'category-form': require('./CategoryForm.vue').default,
        },
        methods: {
            save(item) {
                this.create(item);
                this.dialog = false;
            },
            modalCancel() {
                this.dialog = false;
                this.clearEdited();
            }
        },
    }
</script>
