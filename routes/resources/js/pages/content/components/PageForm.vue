<template>
    <v-card :loading="loadingItem" :disabled="loadingItem">
        <v-card-title>
            <span class="headline mt-2">{{ formTitle }}</span>
        </v-card-title>

        <v-card-text>
            <v-form ref="form">
                <v-text-field v-model="item.title" label="Заголовок" :rules="[requiredRule]"></v-text-field>
                <v-text-field v-model="item.code" label="Символьный код" :error-messages="errors.code"></v-text-field>
            </v-form>
            <v-row>
                <v-col>
                    <span class="subtitle-1">Контент</span>
                    <editor :content="item.content" @changed="content => item.content = content"></editor>
                </v-col>
            </v-row>
            <v-row>
                <v-col>
                    <image-input
                        v-model="item.image"
                        label="Изображение анонса"
                    ></image-input>
                </v-col>
            </v-row>
            <v-row>
                <v-col>
                    <span class="subtitle-1">Текст анонса</span>
                    <editor :content="item.preview_text" @changed="content => item.preview_text = content"></editor>
                </v-col>
            </v-row>
            <meta-form v-if="tab == 'seo'"
                       @changed-meta="metaData => item.meta = metaData"
                       :entity-type="'page'"
                       :entity-id="item.id"></meta-form>
            <v-row>
                <v-col>
                    <roles-selector :attached="item.roles" @changed="roles => item.roles = roles"/>
                </v-col>
            </v-row>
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
        data: () => ({
            tab: 'content',
            loading: false,
        }),
        components: {
            'editor': require('@/components/Editor.vue').default,
            'image-input': require('@/components/ImageInput.vue').default,
            'meta-form': require('../../../components/MetaForm.vue').default,
            'roles-selector': require('@/components/RolesSelector.vue').default,
        },
        created() {
            this.$on('opened', () => {
                this.tab = 'content';

                if (this.item.id){
                    this.loadItem('pages/' + this.item.id);
                }
            });
        },
        computed: {
            formTitle() {
                return this.item.id ? "Редактирование страницы" : "Создание страницы";
            }
        },
    }
</script>
