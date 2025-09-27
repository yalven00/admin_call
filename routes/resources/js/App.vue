<template>
    <v-app :is="layout" data-app>
        <router-view/>
        <!-- <callWindow/> -->
    </v-app>
</template>

<script>
// import callWindow from "@/components/call/Window.vue"

const default_layout = "chat";

export default {
    // components: {
    //     callWindow
    // },
    computed: {
        layout() {
            return (this.$route.meta.layout || default_layout) + '-layout';
        }
    }
}
</script>
