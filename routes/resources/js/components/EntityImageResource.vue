<script>
    import Sortable from '@/mixins/Sortable.js'

    export default {
        extends: require('@/components/Resource.vue').default,
        mixins: [Sortable],
        props: ['entityId', 'entityType'],
        data(){
            return {
                path: "/entities/" + this.entityId + "/images",
                title: "Галерея",
                dialogWidth: "1200px",
                headers: [
                    { text: '', value: 'sort', sortable: false},
                    { text: 'Изображение', value: 'image', sortable: false },
                    { text: 'Действия', value: 'action', sortable: false },
                ]
            }
        },
        components: {
            "item-form": require('./EntityImageForm').default
        },
        computed: {
            urlParams() {
                return {
                    entityType: this.entityType,
                }
            },
        },
    }
</script>
