<template>
    <div class="task-card-info-line">
        <div class="task-card-info-line-line-left">
            <button @click="() => saveBtn()"  class="btn btn__blue btn__blue-inline save-card">Сохранить</button>
            <button class="btn-border">Отменить</button>
        </div>
        <div class="sprint-info-line-tool">
            <div class="btn__not-bg" @click="() => closeModal()"><i class="icon-times"></i></div>
        </div>
    </div>
</template>

<script>

export default {
    name: 'event-info-line',
    components: {},
    computed: {},
    data() {
        return {};
    },
    props: {
    },
    methods: {
        closeModal() {
            this.$emit('close-form-modal');
        },
        saveBtn() {
            this.$emit('save-event-click');
        },
    },
};
</script>

<style scoped>

</style>
