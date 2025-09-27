<template>
    <div class="chat_cart__galery-item chat_cart__galery-item__img">
        <a target="_blank" :href="file.src" data-fancybox="add-message__galery" :data-title="file.title" :title="file.title" :data-type="file.format">
            <img :src="file.src" :alt="file.title">
        </a>
        <span v-if="!hideRemove" class="chat_cart__galery-item__close childe-hover" @click="$emit('fileAction', {action: 'fileUncheck', data: file})"><i class="icon-times"></i></span>
    </div>
</template>

<script>
export default {
    props: ['file', 'hide-remove'],
}
</script>