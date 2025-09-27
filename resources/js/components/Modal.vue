<template>
    <div class="overlay-modal">
        <div class="modal">
            <slot name="form">test form</slot>
        </div>
    </div>
</template>

<script>
    export default {
        name: 'Modal',
        data: () => ({
            modal: null,
        }),
        methods: {
            close() {
                this.$emit('close');
            },
        },
        mounted(){
            let that = this;
            bus.$on('show-modal', function (data) {
                that.modal = data;
            });
            bus.$on('hide-modal', function () {
                that.modal = null;
            });
        },
    }
</script>
