<template>
    <v-list dense nav dark>
        <v-list-item link to="/chat">
            <v-list-item-icon>
                <v-icon>chat</v-icon>
            </v-list-item-icon>
            <v-list-item-content>
                <v-list-item-title>Чат</v-list-item-title>
            </v-list-item-content>
        </v-list-item>

        <!--<v-list-item link to="/settings"  v-permission="'settings.*'">
            <v-list-item-icon>
                <v-icon>settings</v-icon>
            </v-list-item-icon>
            <v-list-item-content>
                <v-list-item-title>Настройки</v-list-item-title>
            </v-list-item-content>
        </v-list-item>-->

        <v-list-group prepend-icon="supervised_user_circle"  v-permission="'users.*|roles.*'">
            <template v-slot:activator>
                <v-list-item-title>Пользователи</v-list-item-title>
            </template>
            <v-list-item v-for="(title, path) in adminItems" link :to="'/' + path" :key="path"  v-permission="path + '.*'">
                <v-list-item-icon></v-list-item-icon>
                <v-list-item-content>
                    <v-list-item-title>{{title}}</v-list-item-title>
                </v-list-item-content>
            </v-list-item>
        </v-list-group>

        <!--<v-list-item link to="/import"  v-permission="'exchange.*'">
            <v-list-item-icon>
                <v-icon>move_to_inbox</v-icon>
            </v-list-item-icon>
            <v-list-item-content>
                <v-list-item-title>Обработка выгрузок</v-list-item-title>
            </v-list-item-content>
        </v-list-item>

        <v-list-item link to="/content"  v-permission="'pages.*'">
            <v-list-item-icon>
                <v-icon>assignment</v-icon>
            </v-list-item-icon>
            <v-list-item-content>
                <v-list-item-title>Контент</v-list-item-title>
            </v-list-item-content>
        </v-list-item>

        <v-list-item link to="/janus_demo_old"  v-role="'Оператор'">
            <v-list-item-icon>
                <v-icon>phone</v-icon>
            </v-list-item-icon>
            <v-list-item-content>
                <v-list-item-title>Janus Demo Old</v-list-item-title>
            </v-list-item-content>
        </v-list-item>

        <v-list-item link to="/janus_demo"  v-role="'Оператор'">
            <v-list-item-icon>
                <v-icon>phone</v-icon>
            </v-list-item-icon>
            <v-list-item-content>
                <v-list-item-title>Janus Demo</v-list-item-title>
            </v-list-item-content>
        </v-list-item>

        <v-list-item link to="/calls"  v-role="'Оператор'">
            <v-list-item-icon>
                <v-icon>phone</v-icon>
            </v-list-item-icon>
            <v-list-item-content>
                <v-list-item-title>Звонки</v-list-item-title>
            </v-list-item-content>
        </v-list-item>-->



    </v-list>
</template>

<script>
    export default {
        data: () => ({
            adminItems: {
                users: 'Пользователи',
                roles: 'Роли',
            },
        })
    }
</script>
