<template>
    <div class="form-modal-user">
        <div class="form-user__title">
            <div class="close-btn btn__not-bg"><i class="icon-times" @click="() => cancel()"></i></div>
            <div class="text_online__bold">{{ title }}</div>

            <div class="search-form">
                <i class="icon-search icons-search"></i>
                <input type="text" v-model="search" name="search" class="inpt-search"
                       placeholder="Имя, должность, отдел...">
                <span class="search-clean" @click="() => this.search = ''">
                <i class="icon-times icons-search"></i>
            </span>
            </div>
            <div class="added-users">
                <div v-for="user in selected" class="added-users__item">{{ user.name_surname }}
                    <span class="added-users__item-close" @click="() => remove(user.id)"><i
                        class="icon-times"></i></span></div>
            </div>
        </div>
        <div class="form-modal__checked-user">
            <div class="chat_cart"
                 v-for="user in users" @click="() => select(user)">
                <chat-avatar :user="user"/>
                <div class="chat_cart__avatar__description">
                    <div class="chat_cart__avatar__name">{{ user.name_surname }}</div>
                </div>
                <div v-if="checked[user.id]" class="cheked-icon"><i class="icon-check-circle"></i></div>
            </div>
        </div>

        <div class="btn-row-form">
            <button type="button" class="btn btn__blue btn__blue-inline" @click="() => save()">{{ titleBtnSave }}
            </button>
            <button type="button" class="btn-border" @click="() => cancel()">{{ titleBtnCancel }}</button>
        </div>

    </div>
</template>

<script>

import ChatAvatar from "@/components/chat/ChatAvatar.vue";

export default {
    name: 'UsersListGroup',
    components: {
        ChatAvatar,
    },
    data() {
        return {
            search: '',
            users: [],
            checked: {},
        };
    },
    props: {
        selected: Array,
        title: {
            type: String,
            required: true
        },
        titleBtnSave: {
            type: String,
            default: 'Сохранить'
        },
        titleBtnCancel: {
            type: String,
            default: 'Отмена'
        },
    },
    methods: {
        save() {
            this.$emit('save', this.selected);
        },
        cancel() {
            this.$emit('cancel');
        },
        remove(userId) {
            let removeIndex = this.selected.map(item => item.id).indexOf(userId);
            this.selected.splice(removeIndex, 1);
            // this.$delete(this.selected, userId);
        },
        select(user) {
            this.selected.push(user);
            this.$set(this.checked, user.id, true);
            // this.$set(this.selected, user.id, user);
        },
    },
    watch: {
        search(search) {
            this.users = [];
            setTimeout(() => {
                if (search !== this.search || !search) return;
                // const urlFilter = `users?filter[name]=${search}&filter[position]=${search}&filter[department]=${search}`;
                const urlFilter = `users?filter[name]=${search}`;
                this.$api.user.getUsers(urlFilter).then(response => {
                    // if (search !== this.search) return;
                    this.users = response.data.data;

                    // for (let item of response.data.data) {
                    //     this.$set(this.users, item.id, item);
                    // }
                });
            }, 500);
        }
    },
};
</script>

<style scoped>

</style>
