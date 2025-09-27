<template>
    <div class="container">
        <left-menu v-if="permissionsLoaded && rolesLoaded" />
        <slot />
        <modal @openModal="(om) => modal = om" />
        <!-- <notification /> -->
        <confirm-dialog ></confirm-dialog>
    </div>
</template>

<style scoped>
.container {
    padding: 0;
}
.overlay-modal {
    left: 0;
}
</style>

<script>
    export default {
        components: {
            'left-menu': require('./components/Menu.vue').default,
            'modal': require('./components/Modal.vue').default,
            'confirm-dialog': require('./components/ConfirmDialog.vue').default
            //'notification': require('./components/Notification.vue').default,
        },
        data: () => ({
            user: {},
            loading: false,
            drawer: false,
            roles: null,
            rolesLoaded: false,
            permissionsLoaded: false,
            modal: null,
        }),
        computed: {
            title() {
                return this.$store.state.title || this.$route.meta.title;
            },
        },
        mounted() {
            this.$auth.load()
                .then(() => {
                    if (this.$auth.check()) {
                        axios.get('/auth/user').then(response => {
                            this.user = response.data;
                            // this.$root.user = this.user;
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
            },
        },
        watch: {
        },
    }
</script>
