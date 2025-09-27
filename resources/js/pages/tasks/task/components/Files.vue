<template>

    <div>
        <div class="task-card-info__tool-item-name">
            <div class="task-card-info__tool-item-name-left">
                <i class="icon-paperclip icon-label"></i>
                <span class="name-text">Файлы</span>
                <button class="btn-round" @click="() => $refs.inputUpload.click()"><i class="icon-plus"></i></button>
                <input v-show="false" ref="inputUpload" type="file" @change="uploadFiles">
            </div>
        </div>

        <div class="task-card-info__tool-item-area chat_cart__file-list">
            <div class="chat_cart__file childe-hover" v-for="file in files">
                <div class="chat_cart__file__type" data-type-file="pdf">{{ file.extension }}</div>
                <div class="chat_cart__file__name" @click="() => openFile(file)">{{ file.original_name }}</div>
                <div class="chat_cart__file__size">{{ file.size }}</div>
                <div class="chat_cart__file__tool">
                    <span class="file__tool-item file__close btn__not-bg" @click="() => remove(file.id)"><i
                        class="icon-times"></i></span>
                </div>
            </div>

            <!--            <div class="more-file">+24</div>-->
        </div>
    </div>
</template>

<script>
import Vue from "vue";
import {mapActions, mapGetters} from "vuex";

export default {
    name: "files",
    computed: {
        ...mapGetters({
            taskDetail: 'task/taskDetailResult',
        }),
        files: {
            get() {
                return this.taskDetail ? this.taskDetail.files : '';
            },
            set(value) {
                this.taskDetail.files = value;
            }
        },
    },
    data() {
        return {};
    },
    methods: {
        ...mapActions({
            setTaskDetail: 'task/setTaskDetail',
        }),
        openFile(file) {
            window.open(file.path, '_blank');
        },
        async remove(fileId) {
            //конфирм
            await Vue.api.common.removeFile(fileId).then((response) => {
                let files = this.taskDetail.files || [];
                let removeIndex = files.map(item => item.id).indexOf(fileId);
                files.splice(removeIndex, 1);
                this.setTaskDetail({
                    ...this.taskDetail, ...{
                        files: files,
                    }
                });
            })
                .catch((error) => {
                    alert('Validation error File upload error');
                    console.warn(error);
                });
        },
        uploadFiles(event) {
            if (!event.target.files[0]) {
                return;
            }

            // let maxFileSize = data.get('max-file-size');
            // if (event.target.files[0].size / 1024 / 1024 > maxFileSize) {
            //     alert('Validation error', `The download file is too large. Max size: ${maxFileSize} MB`);
            //     event.target.value = null;
            //     return;
            // }

            let reader = new FileReader();
            reader.readAsDataURL(event.target.files[0]);
            reader.onloadend = async () => {
                const formData = new FormData();
                formData.append('file', event.target.files[0]);
                await Vue.api.common.files(formData).then((response) => {
                    let files = this.taskDetail.files || [];
                    files.push(response.data);

                    this.setTaskDetail({
                        ...this.taskDetail, ...{
                            files: files,
                        }
                    });
                })
                    .catch((error) => {
                        alert('Validation error File upload error');
                        console.warn(error);
                    });
            };
        }

    },
};
</script>

<style scoped>

</style>
