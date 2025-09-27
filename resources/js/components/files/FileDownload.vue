<template>
    <div class="chat_cart__file">
        <div class="chat_cart__file__type" v-if="file.load"><i class="icon-spinner-alt"></i></div>
        <div class="chat_cart__file__type" :data-type-file="file.extension" v-else>{{ file.extension }}</div>
        <div class="chat_cart__file__name">{{ file.title }}</div>
        <div class="chat_cart__file__size">{{ (file.size / 1021).toFixed(2) }} KB</div>
        <a  v-if="!hideRemove" class="file__tool-item file__download btn__not-bg" :href="file.src" target="_blank"><i class="icon-cloud-download"></i></a>
        <div v-if="!hideRemove" class="chat_cart__file__tool" @click="$emit('fileAction', {action: 'fileUncheck', data: file})">
            <span class="file__tool-item file__close btn__not-bg"><i class="icon-times"></i></span>
        </div>
        <div v-else class="chat_cart__file__tool">
            <a class="file__tool-item file__download btn__not-bg" :href="file.src" target="_blank"><i class="icon-cloud-download"></i></a>
        </div>
    </div>
</template>

<script>
export default {
    props: ['file', 'hide-remove'],
}
</script>