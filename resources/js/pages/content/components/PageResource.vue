<script>
    import Sortable from '@/mixins/Sortable.js'

    export default {
        props: ['category'],
        extends: require('@/components/Resource.vue').default,
        mixins: [Sortable],
        data(){
            return {
                path: "/pages",
                title: "Список страниц",
                dialogWidth: "1200px",
                headers: [
                    { text: '', value: 'sort', sortable: false},
                    { text: 'ID', value: 'id' , sortable: false},
                    { text: 'Заголовок', value: 'title', sortable: false },
                    { text: 'Дата создания', value: 'created_at', sortable: false },
                    { text: 'Дата редактирования', value: 'updated_at', sortable: false },
                    { text: 'Действия', value: 'action', sortable: false },
                    { text: 'Отображать на сайте', value: 'visible', sortable: false },
                ]
            }
        },
        components: {
            "item-form": require('./PageForm.vue').default
        },
        computed: {
            additionalUrlParams() {
                return {category: this.category};
            }
        },
        watch: {
            category(){
                this.loadItems();
            }
        }
    }
</script>
