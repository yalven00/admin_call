<template>
    <form action="" class="form-user" @submit="$helpers.noSubmit" v-if="success">
        <div class="form-user__title">
            <div class="close-btn btn__not-bg" @click="close()"><i class="icon-times"></i></div>
            <div class="text_online__bold">Люди успешно добавлены в группу</div>
        </div>
    </form>
    <form action="" class="form-modal-user" @submit="$helpers.noSubmit" v-else>
        <div class="form-user__title">
            <div class="close-btn btn__not-bg" @click="close"><i class="icon-times"></i></div>
            <div class="text_online__bold">Добавить людей в группу {{ modalData.name }}</div>

            <div class="search-form">
                <i class="icon-search icons-search"></i>
                <input type="text" v-model="search" class="inpt-search" placeholder="Имя, должность, отдел..." />
                <span class="search-clean" @click="clean">
                    <i class="icon-times icons-search"></i>
                </span>
            </div>
            <div class="added-users">
                <div class="added-users__item" v-for="item in updates" :key="item.id" :class="{ 'cross-out':  !!item.join}">{{ item.name }}<!-- <i class="material-icons" v-if="!item.chatroom_id">delete</i>--><span class="added-users__item-close" @click="noUpdate(item)"><i class="icon-times"></i></span></div>
                <!--<div class="added-users__item">Афанасий Фет<span class="added-users__item-close"><i class="icon-times"></i></span></div>
                <div class="added-users__item">Геннадий Зюганов<span class="added-users__item-close"><i class="icon-times"></i></span></div>-->
            </div>
        </div>
        <div class="form-modal__checked-user">
            <!--<div class="chat_cart checked-user" >
                <div class="chat_cart__avatar online">
                    <div class="chat_cart__avatar__img" style="background-image: url('img/user.jpeg')"></div>
                </div>

                <div class="chat_cart__avatar__description">
                    <div class="chat_cart__avatar__name">Михаил Михайлов</div>
                </div>
                <div class="cheked-icon"><i class="icon-check-circle"></i></div>
            </div>

            <div class="chat_cart">
                <div class="chat_cart__avatar">
                    <div class="chat_cart__avatar__img green">C</div>
                </div>

                <div class="chat_cart__avatar__description">
                    <div class="chat_cart__avatar__name">Сергей Бухгалтерия</div>
                </div>
            </div>-->
            <div class="chat_cart" v-for="item in items" :key="item.id" @click="addMember(item)">
                
                <chat-avatar :user="item"/>

                <div class="chat_cart__avatar__description">
                    <div class="chat_cart__avatar__name">{{ item.name }}</div>
                </div>
                <div class="cheked-icon" v-if="item.chatroom_id"><i class="icon-check-circle"></i></div>
            </div>
        </div>

        <div class="btn-row-form">
            <button type="submit" class="btn btn__blue btn__blue-inline" @click="save">Добавить в группу ({{ updatesCount }})</button>
            <button class="btn-border" @click="close">Отмена</button>
        </div>

    </form>
</template>

<style scoped>
.cross-out{
    text-decoration: line-through;
}
</style>

<script>
import { mapGetters, mapActions } from 'vuex'
export default {
    props: ['modalData'],
    data: () => ({
        success: false,
        datasend: '',
        search: null,
        items: {},
        updates: {},
        updatesCount: 0,
    }),
    mounted() {
        this.search = '';
    },
    computed: {
        ...mapGetters({
            matrixClient: 'matrixClient',
        }),
    },
    components: {
        'chat-avatar': require('@/components/chat/ChatAvatar.vue').default,
    },
    methods: {
        close() {
            bus.$emit('hide-modal');
        },
        clean() {
            this.search = '';
        },
        successSave() {
            this.success = true;
            setTimeout(() => bus.$emit('update-members-list'), 500)
            setTimeout(() => {
                this.close();
            }, 2000);
        },
        save() {
            let usersCount = Object.keys(this.updates).length;
            let sucessCount = 0;
            for(let uid in this.updates) {
                let user = this.updates[uid];
                if (user.join) {
                    this.matrixClient.kick(this.modalData.roomId, user.matrix_user, '', () => {
                        sucessCount++;
                        if (sucessCount == usersCount) {
                            this.successSave();
                        }
                    });
                } else {
                    this.matrixClient.invite(this.modalData.roomId, user.matrix_user, () => {
                        sucessCount++;
                        if (sucessCount == usersCount) {
                            this.successSave();
                        }
                    }, '');
                }
            }
        },
        addMember(item) {
            //item.join = !item.join;
            if (this.updates?.[item.id]) {
                this.$delete(this.updates, item.id);
            } else {
                this.$set(this.updates, item.id, item);
            }
        },
        noUpdate(item) {
            let that = this;
            if (that.items?.[item.id]) {
                that.items[item.id].join = !that.items[item.id].join;
            }
            this.$delete(that.updates, item.id);
        },
    },
    watch: {
        search(search) {
            let that = this;
            that.items = {};
            setTimeout(() => {
                if (search != that.search || !search) return;
                this.$api.user.find(search).then(response => {
                    if (search != that.search) return;
                    let matrixUserIds = this.modalData.getMembers().filter(m => ['join', 'invite'].indexOf(m.membership) != -1).map(m => m.userId);
                    for (let item of response.data.data) {
                        if (!item.matrix_user) {
                            continue; 
                        }
                        item.join = matrixUserIds.indexOf(item.matrix_user) != -1;
                        that.$set(that.items, item.id, item);
                    }
                });
            }, 500);
        },
        updates() {
            this.updatesCount = Object.keys(this.updates).length;
        },
    },
};
</script>