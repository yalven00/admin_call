<template>
    <v-card :loading="loadingItem" :disabled="loadingItem">
        <v-card-title>
            <span class="headline">{{ formTitle }}</span>
        </v-card-title>

        <v-card-text class="mt-4">
            <v-form ref="form">
                <v-text-field v-model="item.name" label="Название" :rules="[requiredRule]"></v-text-field>
                <permissions-selector :attached="item.permissions" @changed="permissions => item.permissions = permissions"/>
            </v-form>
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
            'permissions-selector': require('@/components/PermissionsSelector.vue').default,
        },
        computed: {
            formTitle() {
                return this.isEdit() ? "Редактирование роли" : "Создание роли";
            },
        },
    }
</script>
