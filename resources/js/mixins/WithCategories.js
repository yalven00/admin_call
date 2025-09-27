export default
{
    data() {
        let category = parseInt(this.$route.params.category ? this.$route.params.category : 0);
        return {
            searchParams: this.makeSearchParams(category),
            category: category,
        };
    },
    beforeRouteUpdate (to, from, next) {
        this.category = parseInt(to.params.category ? to.params.category : 0);
        this.searchParams = this.makeSearchParams(this.category);
        next();
    },
    methods: {
        makeSearchParams(category) {
            return !category ? {} : {node_id: category};
        },
        mixSearchParams(params) {
            this.searchParams = Object.assign(params, this.makeSearchParams(this.category))
        }
    }
}
