<template>
    <v-card :loading="loading">
        <v-card-title>
            <span class="headline">{{category.title}}</span>
            <v-spacer></v-spacer>

            <span v-if="category.id">
                <v-btn icon large @click="toParent()">
                    <v-icon>arrow_drop_up</v-icon>
                </v-btn>
                <v-dialog v-model="dialog" max-width="500px">
                    <template v-slot:activator="{ on }">
                        <v-btn color="primary" icon large v-on="on">
                            <v-icon>create</v-icon>
                        </v-btn>
                    </template>
                    <category-form :edit-item="category" @save="item => save(item)" @cancel="modalCancel()"></category-form>
                </v-dialog>
                <v-btn color="primary" icon large @click="confirmDelete(category)">
                    <v-icon>remove_circle</v-icon>
                </v-btn>
            </span>
        </v-card-title>
    </v-card>
</template>

<script>
    export default {
        extends: require('@/components/abstract/CRUD.vue').default,
        props: ['categoryId'],
        components: {
            'category-form': require('./CategoryForm.vue').default,
        },
        data: () => ({
            category: {},
            path: "/pages/categories",
            dialog: false,
            messages: {
                updateSuccess: "Категория обновлена",
                deleteSuccess: "Категория удалена",
            },
        }),
        watch: {
            categoryId(){
                this.checkCategory();
            }
        },
        mounted() {
            this.checkCategory();

            this.$on(['item-created', 'item-updated'], (item) => {
                if (item.previewFile) {
                    let formData = new FormData();
                    formData.append('image', item.previewFile);
                    this.axios.post(this.path + '/' + item.id + '/preview',
                        formData,
                        {
                            headers: {
                                'Content-Type': 'multipart/form-data'
                            }
                        })
                        .finally(() => {
                            this.checkCategory();
                        });
                }
            });
            this.$on('item-deleted', () => {
                this.toParent();
            })
        },
        methods: {
            save(item) {
                this.update(item);
                this.dialog = false;
            },
            toParent() {
                this.$router.push('/content/' + this.category.parent_id);
            },
            modalCancel() {
                this.dialog = false;
                this.clearEdited();
            },
            checkCategory() {
                if (this.categoryId > 0) {
                    this.loading = true;
                    this.axios.get(this.path + "/" + this.categoryId)
                        .then(response => {
                            this.category = response.data;
                        })
                        .catch(error => {
                            this.$router.push('/content');
                        })
                        .finally(() => {
                            this.loading = false;
                        });
                }
                else {
                    this.category = {
                        id: 0,
                        title: "Без категории",
                    };
                }
            },
            confirmDelete(item) {
                bus.$emit('confirm-dialog', {
                    text: 'Вы действительно хотите удалить категорию ' + item.title + '? Будут удалены все дочерние элементы.',
                    confirmCallback: () => {
                        this.deleteItem(item.id);
                    }
                })
            }
        }
    }
</script>
