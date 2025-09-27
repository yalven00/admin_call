<template>
    <div class="task-card-info__addiction">
        <div class="task-card-info__addiction-tab" @click="addiction = !addiction">
            <button class="btn__not-bg" v-bind:class="{ 'btn__not-bg__active': addiction }"><i
                class="icon-priority_low"></i></button>
            <div class="task-card-info__addiction-tab-name">Зависимости и блокировки</div>
        </div>
        <div class="task-card-info__addiction-list" v-if="addiction">
            <div class="task-card-info__tool-item-name">
                <div class="task-card-info__tool-item-name-left">
                    <i class="icon-link-h icon-label"></i>
                    <span class="name-text">Зависит от</span>
                    <button class="btn-round"><i class="icon-plus"></i></button>
                </div>
            </div>

            <div class="task-card-info__tool-item-name">
                <div class="task-card-info__tool-item-name-left">
                    <i class="icon-padlock icon-label"></i>
                    <span class="name-text">Блокирует</span>
                    <button class="btn-round"><i class="icon-plus"></i></button>
                </div>
            </div>

        </div>

    </div>

</template>

<script>
export default {
    name: 'addiction',
    data() {
        return {
            addiction: false,
        };
    },
};
</script>

<style scoped>

</style>
