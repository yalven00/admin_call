import Vue from 'vue'
import Vuetify from 'vuetify/lib'

Vue.use(Vuetify);

export default new Vuetify({
    icons: {
        iconfont: 'mdi',
    },
    theme: {
        themes: {
            light: {
                primary: '#3C85E8',
                secondary: '#F5F5F5',
            },
        },
    },
    /*theme: {
        themes: {
            light: {
                primary: '#f58220',
                secondary: '#37474f',
                accent: '#3f51b5',
                error: '#f44336',
                warning: '#ffeb3b',
                info: '#2196f3',
                success: '#4caf50',
            },
        },
    },*/
})