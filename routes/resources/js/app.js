import './bootstrap'
import Vue from 'vue'
import vuetify from './plugins/vuetify'
import '@mdi/font/css/materialdesignicons.css'
import 'material-icons/iconfont/material-icons.css';
import CKEditor from 'ckeditor4-vue'
import store from './store/'
import AudioVisual from 'vue-audio-visual'
import VEmojiPicker from 'v-emoji-picker';

import router from './router'
import './directives'
import './auth'

import helpers from './helpers'

import * as api from "@/api";

// import { createClient } from '@supabase/supabase-js'
// const supabase = createClient(process.env.MIX_SUPABASE_PUBLIC_REST_URL, process.env.MIX_SUPABASE_ANON_KEY);

const plugin = {
    install () {
        Vue.helpers = helpers
        Vue.prototype.$helpers = helpers

        Vue.api = api
        Vue.prototype.$api = api

        // Vue.supabase = supabase
        // Vue.prototype.$supabase = supabase
    }
}

Vue.use(plugin)

Vue.use(AudioVisual)

Vue.use(VEmojiPicker);

Vue.component('outer-layout', require('./layouts/Outer.vue').default);
Vue.component('inner-layout', require('./layouts/Inner.vue').default);
Vue.component('chat-layout', require('./layouts/Chat.vue').default);
Vue.component('app', require('./App.vue').default);

Vue.use(CKEditor);

new Vue({
    vuetify,
    router,
    store,
}).$mount('#app');
