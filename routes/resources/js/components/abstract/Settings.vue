<script>
    export default {
        data: () => ({
            loading: false,
            settings:{},
        }),
        mounted() {
            this.loadSettings();
        },
        methods: {
            loadSettings() {
                this.loading = true;
                this.axios.get('/settings')
                    .then(response => {
                        this.setSettings(response.data);
                    })
                    .finally(() => {
                        this.loading = false;
                    })
            },
            setSettings(items) {
                items.forEach(item => {
                    if (item.type === 'json') {
                        this.settings[item.key] = JSON.parse(item.value);
                    }
                    else {
                        this.settings[item.key] = item.value;
                    }
                });
            },
            save() {
                this.axios.post('/settings', this.settings)
                    .then(response => {
                        bus.$emit('success-alert', 'Настройки сохранены');
                        this.loadSettings();
                    })
                    .catch(error => {
                        console.log(error);
                        bus.$emit('error-alert', 'Ошибка');
                    })
            }
        }
    }
</script>
