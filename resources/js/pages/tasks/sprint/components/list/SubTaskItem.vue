<template>
    <div class="subtask-item task-item__move">
        <div class="subtask-item-left">
            <i :class="getClassByType(task.type)"></i>
            <div class="subtask-item-name">
                <div class="subtask-item-name-text"> {{ task.title }}</div>
            </div>

        </div>
        <div class="subtask-item-right">
            <div class="task-file"><i class="icon-paperclip"></i>1</div>

            <div class="active-user-task__img">
                <div class="active-user-task__img-item"
                     style="background-image: url('/img/user.jpeg');"></div>
            </div>
            <div class="btn__not-bg btn-active-menu"><i class="icon-ellipsis-v"></i>
                <ul class="chat_cart__active_menu">
                    <li class="chat_cart__active_menu__item"><i
                        class="icon-bell-slash notifications-icon"></i>Выключить звук
                    </li>
                </ul>
            </div>
        </div>
    </div>
</template>

<script>
export default {
    name: "sub-Task-item",
    props: {
        task: Object,
    },
    methods: {
        getClassByType(type) { // todo refactor common method
            if (type === 1) {
                return 'icon-check-circle task-list__item-type';
            } else if (type === 2) {
                return 'icon-file-check task-list__item-type';
            }
            return '';
        },
    },
};
</script>

<style scoped>

</style>
