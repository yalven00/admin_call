import Vue from 'vue'
import VueRouter from 'vue-router'

Vue.use(VueRouter);
Vue.router =  new VueRouter({
    history: true,
    mode: 'history',
    base: '/',
    routes: [
        {
            path: '/',
            name: 'login', //todo [vue-router] Duplicate named routes definition: { name: "login", path: "/login" }
            component: require('./pages/Login.vue').default,
            meta: {
                auth: false,
                layout: 'outer'
            }
        },
        {
            path: '/login',
            name: 'login', //todo [vue-router] Duplicate named routes definition: { name: "login", path: "/login" }
            component: require('./pages/Login.vue').default,
            meta: {
                auth: false,
                layout: 'outer'
            }
        },
        /*{
            path: '/main',
            name: 'mian',
            component: require('./pages/main/Index.vue').default,
            meta: {
                auth: true,
                title: 'Главная'
            }
        },
        {
            path: '/dashboard',
            name: 'dashboard',
            component: require('./pages/Dashboard.vue').default,
            meta: {
                auth: true,
                title: 'Главная'
            }
        },*/
        {
            path: '/users',
            name: 'users-list',
            component: require('./pages/users/Index.vue').default,
            meta: {
                auth: true,
                title: 'Пользователи'
            }
        },
        {
            path: '/tasks',
            name: 'tasks-list-main',
            component: require('./pages/tasks/task/List.vue').default,
            meta: {
                auth: true,
                title: 'Задачи',
                layout: 'chat'
            },
            // children: []
        },
        {
            path: '/tasks/list',
            name: 'tasks-list',
            component: require('./pages/tasks/task/List.vue').default,
            meta: {
                auth: true,
                title: 'Задачи',
                layout: 'chat'
            }
        },
        {
            path: '/tasks/kanban',
            name: 'tasks-kanban',
            component: require('./pages/tasks/task/Kanban.vue').default,
            meta: {
                auth: true,
                title: 'Задачи',
                layout: 'chat'
            }
        },
        {
            path: '/tasks/gant',
            name: 'tasks-gant',
            component: require('./pages/tasks/task/List.vue').default,
            meta: {
                auth: true,
                title: 'Задачи',
                layout: 'chat'
            }
        },
        {
            path: '/tasks/sprint/:id?',
            name: 'tasks-sprint',
            component: require('./pages/tasks/sprint/Sprint.vue').default,
            meta: {
                auth: true,
                title: 'Задачи - спринт',
                layout: 'chat'
            }
        },
        {
            path: '/tasks/sprint/view/:id',
            name: 'tasks-sprint-view',
            component: require('./pages/tasks/sprint/View.vue').default,
            meta: {
                auth: true,
                title: 'Задачи - спринт',
                layout: 'chat'
            }
        },
        {
            path: '/tasks/task/:id-:slug',
            name: 'task-view',
            component: require('./pages/tasks/task/View.vue').default,
            meta: {
                auth: true,
                // title: 'Задачи',
                layout: 'chat'
            }
        },

        {
            path: '/roles',
            name: 'roles-list',
            component: require('./pages/roles/Index.vue').default,
            meta: {
                auth: true,
                title: 'Роли'
            }
        },
        /*{
            path: '/import',
            name: 'import',
            component: require('./pages/exchange/Import.vue').default,
            meta: {
                auth: true,
                title: 'Импорт выгрузок'
            }
        },*/
        {
            path: '/settings',
            name: 'settings',
            component: require('./pages/settings/Settings').default,
            meta: {
                auth: true,
                title: 'Настройки'
            }
        },
        /*{
            path: '/janus_demo_old',
            name: 'janus_demo_old',
            component: require('./pages/janus_demo_old/Index.vue').default,
            meta: {
                auth: true,
                title: 'Janus Demo Old',
                layout: 'outer'
            }
        },
        {
            path: '/janus_demo',
            name: 'janus_demo',
            component: require('./pages/janus_demo/Index.vue').default,
            meta: {
                auth: true,
                title: 'Janus Demo',
                layout: 'calls'
            }
        },
        {
            path: '/calls',
            name: 'calls',
            component: require('./pages/calls/Index.vue').default,
            meta: {
                auth: true,
                title: 'Звонки',
                layout: 'calls'
            }
        },
        {
            path: '/content/:category?',
            name: 'content',
            component: require('./pages/content/Index.vue').default,
            meta: {
                auth: true,
                title: 'Страницы'
            }
        },*/
        {
            path: '/chat',
            name: 'chat',
            component: require('./pages/chat/Index.vue').default,
            meta: {
                auth: true,
                title: 'Чат',
                layout: 'chat'
            }
        },
    ],
});
Vue.router.beforeEach((to, from, next) => {
    document.title = to.name;
    next();
});

export default Vue.router;
