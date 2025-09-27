<template>
    <div class="menu">
        <div class="menu__top-block">
            <a href="#" class="top-box__menu logo-area">
                <img src="/img/logo.svg" alt="logo">
            </a>
            <router-link class="btn btn__nemu btn__nemu__active" to="/chat"><i class="icon-comment-alt-lines"></i></router-link>
            <router-link class="btn btn__nemu tooltipe-hover" to="/users" v-permission="'users.*|roles.*'"><i class="icon-user-square"></i> <span class="tooltipe">Пользователи</span></router-link>
            <router-link class="btn btn__nemu tooltipe-hover" to="/tasks/list" ><i class="icon-web-section"></i> <span class="tooltipe">Задачи</span></router-link>
            <!--<a class="btn btn__nemu tooltipe-hover" href="/settings" v-permission="'settings.*'"><i class="icon-setting"></i> <span class="tooltipe">Настройки</span></a>-->
<!--            <a class="btn btn__nemu tooltipe-hover" href="/users" v-permission="'users.*|roles.*'"><i class="icon-user-square"></i> <span class="tooltipe">Пользователи</span></a>-->
        </div>
        <div class="menu__bottom-block">
            <button class="btn btn__nemu" @click="$auth.logout()"><i class="icon-signout"></i></button>
        </div>
    </div>
</template>

<script>
    export default {
        data: () => ({
            adminItems: {
                users: 'Пользователи',
                roles: 'Роли',
            },
        }),
        components: {
            'content-menu': require('@/pages/content/components/CategoriesMenu.vue').default,
        },
    }
</script>
