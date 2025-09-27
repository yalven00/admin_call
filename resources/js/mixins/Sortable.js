import Sortable from "sortablejs";

export default {
    mounted () {
        new Sortable(
            this.$refs.dataTable.$el.getElementsByTagName('tbody')[0],
            {
                draggable: '.v-data-table tbody tr',
                handle: '.sortHandle',
                onEnd: this.dragReorder
            }
        );
    },
    methods: {
        dragReorder ({oldIndex, newIndex}) {
            this.loading = true;
            this.axios.put(this.path + '/order/' + this.items[oldIndex].order + '/' + this.items[newIndex].order)
                .finally(() => {
                    this.loading = false;
                    this.$emit('changed-order');
                });
        },
    },
}
