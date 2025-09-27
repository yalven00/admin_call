<script>
    export default {
        extends: require('@/components/Resource.vue').default,
        data(){
            return {
                path: "/roles",
                title: "Список ролей",
                dialogWidth: "1200px",
                headers: [
                    { text: 'ID', value: 'id' },
                    { text: 'Название роли', value: 'name' },
                    { text: 'Дата создания', value: 'created_at' },
                    { text: 'Действия', value: 'action', sortable: false },
                ]
            }
        },
        components: {
            "item-form": require('./RoleForm.vue').default
        }
    }
</script>
