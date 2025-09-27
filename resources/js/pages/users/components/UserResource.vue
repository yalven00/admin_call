<script>
    export default {
        extends: require('@/components/Resource.vue').default,
        data(){
            return {
                path: "/users",
                title: "",
                dialogWidth: "1200px",
                headers: [
                    { text: 'ID', value: 'id' },
                    { text: 'ФИО', value: 'name' },
                    { text: 'Должность', value: 'position' },
                    { text: 'Отдел', value: 'department' },
                    { text: 'E-mail', value: 'email' },
                    { text: 'SIP', value: 'sip.number' },
                    //{ text: 'Дата создания', value: 'created_at' },
                    { text: 'Заблокировать аккаунт', value: 'blocked', sortable: false },
                    { text: 'Действия', value: 'action', sortable: false },
                ]
            }
        },
        components: {
            "item-form": require('./UserForm.vue').default
        }
    }
</script>
