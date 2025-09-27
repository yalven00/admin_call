<template>
    <div>
        <h1>{{ item.title }}</h1>
        <img v-if="item.image" :src="item.image.url" stryle="float: left; margin: 5px;" />
        <p v-html="item.content"></p>
    </div>
</template>

<script>
export default {
    data: () => ({
        item: [],
    }),
    computed: {
        page() {
            return this.$route.params.page ? this.$route.params.page : 0;
        }
    },
    beforeRouteUpdate (to, from, next) {
        this.page = to.params.page ? to.params.page : 0;
        next();
    },
    watch: {
        page() {
            this.loadItem();
        },
    },
    mounted() {
        this.loadItem();
    },
    methods: {
        loadItem() {
            this.axios.get('/content/item?page=' + this.page)
                .then(response => {
                    console.log(response.data);
                    this.item = response.data;
                })
                .finally(() => {
                });
        },
    },
}
</script>
