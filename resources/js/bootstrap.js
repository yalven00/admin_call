import Vue from 'vue'
import VueAxios from 'vue-axios'
import VueGates from 'vue-gates';

window._ = require('lodash');
window.bus = new Vue();


//window.Olm = require('@matrix-org/olm');

Vue.use(VueGates);

Object.defineProperty(Vue.prototype, '$_', { value: _ });

/**
 * We'll load jQuery and the Bootstrap jQuery plugin which provides support
 * for JavaScript based Bootstrap features such as modals and tabs. This
 * code may be modified to fit the specific needs of your application.
 */

/*try {
    window.Popper = require('popper.js').default;
    window.$ = window.jQuery = require('jquery');

    require('bootstrap');
} catch (e) {}*/

/**
 * We'll load the axios HTTP library which allows us to easily issue requests
 * to our Laravel back-end. This library automatically handles sending the
 * CSRF token as a header based on the value of the "XSRF" token cookie.
 */

window.axios = require('axios');
axios.defaults.baseURL = `${process.env.MIX_APP_URL}/api`;
//axios.defaults.baseURL = `${location.protocol}//${location.hostname}:${location.port}/api`;

window.axios.defaults.headers.common['X-Requested-With'] = 'XMLHttpRequest';
Vue.use(VueAxios, axios);


/**
 * Next we will register the CSRF Token as a common header with Axios so that
 * all outgoing HTTP requests automatically have it attached. This is just
 * a simple convenience so we don't have to attach every token manually.
 */

let token = document.head.querySelector('meta[name="csrf-token"]');

if (token) {
    window.axios.defaults.headers.common['X-CSRF-TOKEN'] = token.content;
} else {
    console.error('CSRF token not found: https://laravel.com/docs/csrf#csrf-x-csrf-token');
}

/**
 * Echo exposes an expressive API for subscribing to channels and listening
 * for events that are broadcast by Laravel. Echo and event broadcasting
 * allows your team to easily build robust real-time web applications.
 */

// import Echo from 'laravel-echo'

// window.Pusher = require('pusher-js');

// window.Echo = new Echo({
//     broadcaster: 'pusher',
//     key: process.env.MIX_PUSHER_APP_KEY,
//     cluster: process.env.MIX_PUSHER_APP_CLUSTER,
//     encrypted: true
// });


window.moment = require('moment');
moment.locale('ru');

import Lang from 'lang.js'
window.Lang = new Lang({
    messages: {
        'ru.app': require('../lang/ru/app.php')
    },
    locale: 'ru',
});

Vue.prototype.$Lang = window.Lang;

window.axios.interceptors.response.use(
    response => response,
    error => {
        // Handle Forbidden
        if (error.response.status === 403) {
            bus.$emit('error-alert', 'Ошибка доступа');
            setTimeout(() => {
                window.location.href = '/chat';
            }, 1000);
        }
        else if (error.response.status === 401) {
            //window.location.href = '/login';
        }
        return Promise.reject(error)
    }
);

