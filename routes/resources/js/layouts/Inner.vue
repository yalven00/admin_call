<template>
        <v-app>
            <!-- <v-app-bar app color="primary" dark>
                <v-app-bar-nav-icon @click.stop="drawer = !drawer"></v-app-bar-nav-icon>

                <v-toolbar-title>{{title}}</v-toolbar-title>

                <div class="flex-grow-1"></div>

                <v-menu left bottom>
                    <template v-slot:activator="{ on }">
                        <v-btn icon v-on="on">
                            <v-icon>mdi-dots-vertical</v-icon>
                        </v-btn>
                    </template>
                    <v-list>
                        <v-list-item @click="flushCache">
                            <v-list-item-title>Сбросить кеш</v-list-item-title>
                        </v-list-item>
                        <v-list-item @click="$auth.logout()">
                            <v-list-item-title>Выйти</v-list-item-title>
                        </v-list-item>
                    </v-list>
                </v-menu>
            </v-app-bar> -->
            

            <v-navigation-drawer color="primary" v-model="drawer" app permanent absolute width="65">
                <v-list>
                    <v-list-item class="px-2" link :to="'/'">
                        <v-img src="/img/logo.svg" height="23" width="20" contain></v-img>
                    </v-list-item>

                    <!-- <v-list-item link>
                        <v-list-item-content>
                            <v-list-item-title class="text-h6">
                                {{ user.name }}
                            </v-list-item-title>
                        </v-list-item-content>
                    </v-list-item> -->
                </v-list>
                <!-- <div class="mx-2" style="min-height: 53px;">
                    <v-row>
                        <v-col cols="12" sm="3">
                            <v-img src="/img/logo.svg" height="23px" width="20px" contain></v-img>
                        </v-col>
                        <v-col cols="12" sm="9" class="d-flex align-center">
                            <div class="white--text subtitle-2" style="line-height: 1.275rem">
                                {{ user.name }}
                            </div>
                        </v-col>
                    </v-row>
                </div> -->

                <v-divider></v-divider>

                <left-menu v-if="permissionsLoaded && rolesLoaded" class="ml-1"></left-menu>

                <template v-slot:append>
                    <v-list dense nav dark class="mb-4 ml-1">
                        <v-list-item @click="$auth.logout()">
                            <v-list-item-icon>
                                <v-icon>logout</v-icon>
                            </v-list-item-icon>
                            <v-list-item-content>
                                <v-list-item-title>Выйти</v-list-item-title>
                            </v-list-item-content>
                        </v-list-item>
                    </v-list>
                </template>
            </v-navigation-drawer>

            <v-main>
                <v-overlay v-if="loading">
                    <v-progress-circular indeterminate></v-progress-circular>
                </v-overlay>

                <slot />
            </v-main>

            <v-footer app>
            </v-footer>

            <snackbar></snackbar>

            <confirm-dialog ></confirm-dialog>
        </v-app>
</template>

<style scoped>
    #app {
        /*max-width: 1440px !important;
        margin: 0 auto;*/
    }
</style>

<script>
    export default {
        components: {
            'left-menu': require('./components/AdminMenu.vue').default,
            'snackbar': require('./components/Snackbar.vue').default,
            'confirm-dialog': require('./components/ConfirmDialog.vue').default
        },
        data: () => ({
            user: {},
            loading: false,
            drawer: null,
            roles: null,
            rolesLoaded: false,
            permissionsLoaded: false,
        }),
        computed: {
            title() {
                return this.$route.meta.title;
            }
        },
        mounted(){
            this.$auth.load()
                .then(() => {
                    if (this.$auth.check()) {
                        axios.get('/auth/user').then(response => {
                            this.user = response.data;
                            this.$helpers.viewAsUser(this, this.user, false);
                            this.rolesLoaded = true;
                        });

                        axios.get('/user/roles').then(response => {
                            let roles = response.data;
                            this.$gates.setRoles(roles);
                            this.rolesLoaded = true;
                        });

                        axios.get('/permissions').then(response => {
                            let permissions = response.data;
                            this.$gates.setPermissions(permissions);
                            this.permissionsLoaded = true;
                        });
                    }
                });
            let component = this;
            bus.$on('content-loading', function (loading) {
                component.loading = loading;
            });

        },
        methods: {
            flushCache() {
                axios.put('/cache/flush').then(response => {
                    bus.$emit('success-alert', 'Кеш успешно сброшен')
                });
            }
        }
    }
</script>
