<template>
    <ckeditor v-model="modelContent" :config="editorConfig"></ckeditor>
</template>

<script>
    export default {
        props: ['content'],
        data() {
            return {
                editorConfig: {
                    toolbar: [
                        {
                            name: 'clipboard',
                            items: ['Undo', 'Redo']
                        },
                        {
                            name: 'styles',
                            items: ['Format', 'Font', 'FontSize']
                        },
                        {
                            name: 'colors',
                            items: ['TextColor', 'BGColor']
                        },
                        {
                            name: 'align',
                            items: ['JustifyLeft', 'JustifyCenter', 'JustifyRight', 'JustifyBlock']
                        },
                        '/',
                        {
                            name: 'basicstyles',
                            items: ['Bold', 'Italic', 'Underline', 'Strike', 'RemoveFormat', 'CopyFormatting']
                        },
                        {
                            name: 'links',
                            items: ['Link', 'Unlink']
                        },
                        {
                            name: 'paragraph',
                            items: ['NumberedList', 'BulletedList', '-', 'Outdent', 'Indent', '-', 'Blockquote']
                        },
                        {
                            name: 'insert',
                            items: ['Image', 'Table']
                        },
                        {
                            name: 'tools',
                            items: ['Maximize']
                        },
                        {
                            name: 'editing',
                            items: ['Scayt', 'Source']
                        }
                    ],
                    extraPlugins: 'print,format,font,colorbutton,justify,image2',
                    removePlugins: 'image',
                    filebrowserImageBrowseUrl: '/file-manager/ckeditor',
                },
                modelContent: this.content ? this.content : ""
            };
        },
        mounted() {
            if (!this.content) {
                this.$emit('changed', "");
            }
        },
        watch: {
            content() {
                this.modelContent = this.content ? this.content : "";
            },
            modelContent() {
                if (this.modelContent !== this.content) {
                    this.$emit('changed', this.modelContent);
                }
            }
        },
    }
</script>
