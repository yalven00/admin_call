<template>
    <div>
        <div class="task-card-info__tool-item-name">
            <div class="task-card-info__tool-item-name-left">
                <i class="icon-calendar icon-label"></i>
                <span class="name-text">Мероприятия</span>
                <button class="btn-round"><i class="icon-plus"></i></button>
            </div>
        </div>

        <div class="task-card-info__tool-item-area list-events">
            <div class="button-dushed-blue">
                + Добавить планирование
            </div>
            <div class="button-dushed-blue">
                + Добавить ревью
            </div>
        </div>
    </div>
</template>

<script>
export default {
    name: "sprint-events",
    computed: {
    },
    data() {
        return {
        };
    },
    props: {
    },
};
</script>

<style scoped>

</style>
