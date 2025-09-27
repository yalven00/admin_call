<template>
    <v-card :loading="loadingItem" :disabled="loadingItem">
        <v-card-title>
            <span class="headline">{{ formTitle }}</span>
        </v-card-title>

        <v-card-text class="mt-4">
            <v-form ref="form">
                <v-text-field v-model="item.last_name" label="Фамилия" :rules="[requiredRule]"></v-text-field>
                <v-text-field v-model="item.first_name" label="Имя" :rules="[requiredRule]"></v-text-field>
                <v-text-field v-model="item.second_name" label="Отчество"></v-text-field>
                <v-text-field v-model="item.position" label="Должность"></v-text-field>
                <v-text-field v-model="item.department" label="Отдел"></v-text-field>
                <v-text-field v-model="item.snils" label="СНИЛС"></v-text-field>
                <v-text-field v-model="item.email" label="E-mail" :rules="[requiredRule, emailRule]"></v-text-field>
                <v-text-field v-model="item.password" label="Пароль" type="password" :rules="passwordRules"></v-text-field>
                <v-text-field v-model="item.number" label="Телефон"></v-text-field>
                <v-text-field v-model="item.matrix_password" label="Пароль для matrix"></v-text-field>
                <roles-selector :attached="item.roles" @changed="roles => item.roles = roles"/>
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
            'roles-selector': require('@/components/RolesSelector.vue').default,
            'permissions-selector': require('@/components/PermissionsSelector.vue').default,
        },
        computed: {
            formTitle() {
                return this.isEdit() ? "Редактирование пользователя" : "Создание пользователя";
            },
            passwordRules() {
                return this.isEdit() ? [this.passwordRule] : [this.requiredRule, this.passwordRule]
            }
        },
    }
</script>
