<template>
    <v-card :loading="loadingItem" :disabled="loadingItem">
        <v-card-title>
            <span class="headline">{{ formTitle }}</span>
        </v-card-title>

        <v-card-text class="mt-4">
            <v-form ref="form">
                <v-text-field  v-model="item.title" label="Заголовок"></v-text-field>
                <v-row>
                    <v-col>
                        <image-input
                            v-model="item.image"
                            label="Фотография"
                        ></image-input>
                    </v-col>
                </v-row>
            </v-form>
        </v-card-text>

        <v-card-actions>
            <v-spacer></v-spacer>
            <v-btn color="darken-1" text @click="cancel">Отмена</v-btn>
            <v-btn color="primary darken-1" @click="save">Сохранить</v-btn>
        </v-card-actions>
    </v-card>
</template>

<script>
    export default {
        extends: require('@/components/abstract/Form.vue').default,
        components: {
            'image-input': require('@/components/ImageInput.vue').default,
        },
        computed: {
            formTitle() {
                return this.isEdit() ? "Редактирование фотографии" : "Создание фотографии";
            }
        },
    }
</script>
