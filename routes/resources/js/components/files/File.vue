<template>
    <file-image v-if="file.format=='image'" @fileAction="e => {$emit('fileAction', e)}" :file="file" :hide-remove="hideRemove" />
    <file-video v-else-if="file.format=='video'" @fileAction="e => {$emit('fileAction', e)}" :file="file" :hide-remove="hideRemove" />
    <file-audio v-else-if="file.format=='audio'" @fileAction="e => {$emit('fileAction', e)}" :file="file" :hide-remove="hideRemove" />
    <file-download v-else @fileAction="e => {$emit('fileAction', e)}" :file="file" :hide-remove="hideRemove" />
</template>

<script>
export default {
    props: ['file', 'hide-remove'],
    components: {
        'file-image': require('./FileImage.vue').default,
        'file-video': require('./FileVideo.vue').default,
        'file-audio': require('./FileAudio.vue').default,
        'file-download': require('./FileDownload.vue').default,
    },
}
</script>