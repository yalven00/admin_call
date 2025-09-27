import Vue from 'vue'

import auth                  from '@websanova/vue-auth/dist/v2/vue-auth.esm.js';
import driverAuthBearer      from '@websanova/vue-auth/dist/drivers/auth/bearer.esm.js';
import driverHttpAxios       from '@websanova/vue-auth/dist/drivers/http/axios.1.x.esm.js';
import driverRouterVueRouter from '@websanova/vue-auth/dist/drivers/router/vue-router.2.x.esm.js';

Vue.use(auth, {
    plugins: {
        http: Vue.axios, // Axios
        router: Vue.router,
    },
    drivers: {
        auth: driverAuthBearer,
        http: driverHttpAxios,
        router: driverRouterVueRouter,
    },
    options: {
        rolesKey: 'type',
        notFoundRedirect: {name: 'chat'},
        tokenDefaultKey: 'dls-admin',
        tokenStore: ['localStorage'],
        loginData: {url: 'auth/login', method: 'POST', redirect: '', fetchUser: true},
        logoutData: {url: 'auth/logout', method: 'POST', redirect: '/login', makeRequest: true},
        fetchData: {url: 'auth/user', method: 'GET', enabled: false},
        refreshData: {url: 'auth/refresh', method: 'GET', enabled: true, interval: 30},
    }
});
