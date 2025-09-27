<template>
    <v-card :loading="loadingItem" :disabled="loadingItem">
        <v-card-title>
            <span class="headline">{{ formTitle }}</span>
        </v-card-title>

        <v-card-text>
            <v-tabs v-model="tab">
                <v-tab :href="`#content`">Контент</v-tab>
                <v-tab :href="`#seo`">SEO</v-tab>

                <v-tab-item class="mt-4" value="content">
                    <v-form ref="form">
                        <v-text-field v-model="item.title"
                                      label="Заголовок"
                                      :rules="[requiredRule]"></v-text-field>
                        <v-text-field v-model="item.code"
                                      label="Символьный код"></v-text-field>
                        <v-select v-model="item.template_type_value" :items="typesTemplates" label="Шаблон"></v-select>
                    </v-form>
                    <v-row>
                        <v-col>
                            <image-input
                                v-model="item.image"
                                label="Изображение анонса"
                            ></image-input>
                        </v-col>
                    </v-row>
                    <roles-selector :attached="item.roles" @changed="roles => item.roles = roles"/>
                </v-tab-item>
                <v-tab-item class="mt-4" value="seo">
                    <meta-form v-if="tab == 'seo'"
                               @changed-meta="metaData => item.meta = metaData"
                               :entity-type="'page_category'"
                               :entity-id="item.id"></meta-form>
                </v-tab-item>
            </v-tabs>
        </v-card-text>

        <v-card-actions>
            <v-spacer></v-spacer>
            <v-btn color="primary darken-1" text @click="cancel">Отмена</v-btn>
            <v-btn color="primary darken-1" text @click="save">Сохранить</v-btn>
        </v-card-actions>
    </v-card>
</template>

<script>
    export default {
        extends: require('@/components/abstract/Form.vue').default,
        components: {
            'meta-form': require('../../../components/MetaForm.vue').default,
            'image-input': require('@/components/ImageInput.vue').default,
            'roles-selector': require('@/components/RolesSelector.vue').default,
        },
        data: () => ({
            'tab': 'content',
            templateTypes: [],
            oldCategories: [],
        }),
        mounted() {
            this.$on('opened', () => {
                this.tab = 'content';

                if (this.item.id){
                    this.loadItem('pages/categories/' + this.item.id);
                }
            });
        },
        created() {
            this.loadTemplateTypes();
        },
        computed: {
            formTitle() {
                if (this.item.id) {
                    return "Редактирование категории";
                }
                else if (this.item.parent_id){
                    return "Создание субкатегории";
                }
                else {
                    return "Создание категории";
                }
            },
            typesTemplates() {
                return this.$helpers.translateItems(this.templateTypes, 'category_template_type')
            },
        },
        methods: {
            loadTemplateTypes() {
                this.axios.get('pages/categories/types')
                    .then(response => {
                        this.templateTypes = response.data;
                    });
            },
        }
    }
</script>
