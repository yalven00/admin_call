<template>
    <div class="task-card-info-line">
        <div class="task-card-info-line-line-left">
            <button @click="() => saveBtn()" class="btn btn__blue btn__blue-inline">Сохранить</button>
        </div>
        <div class="sprint-info-line-tool">
            <div class="btn__not-bg btn-active-menu"><i class="icon-ellipsis-v"></i>
                <ul class="chat_cart__active_menu">
                    <li class="chat_cart__active_menu__item"><i class="icon-bell-slash notifications-icon"></i>Выключить
                        звук
                    </li>
                </ul>
            </div>
            <div class="btn__not-bg" @click="() => closeModal()"><i class="icon-times"></i></div>
        </div>
    </div>
</template>

<script>

export default {
    name: 'info-line',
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
            this.$emit('save-task-click');
        },
    },
};
</script>

<style scoped>

</style>
