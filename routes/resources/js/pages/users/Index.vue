<template>
    <div class="container-content admin-panel">
        <div :class="'content-all-area content-all-area__column ' + (viewItem ? 'chat-content__2-3' : '')">
            <div class="top-box">
                <div class="tob-box__row">
                    <div class="tob-box__name-user">
                        <h2>Сотрудники</h2>
                        <div class="top-info-group-button">
                        </div>
                    </div>

                    <div class="active-button-list">
                        <div class="search-block">
                            <form action="" class="search-form">
                                <div class="icons-search open-search-form">
                                    <i class="icon-search"></i>
                                </div>
                                <input type="text" name="search" class="inpt-search"
                                       placeholder="Имя, должность, отдел...">
                                <span class="search-clean">
                                        <i class="icon-times icons-search"></i>
                                    </span>
                            </form>
                        </div>
                        <import />
                    </div>
                </div>
            </div>
            <div class="admin-user-block admin-user-row">

                <resource :table-slots="tableSlots" ref="list">
                    <template v-for="slot in tableSlots" v-slot:[slot]="{ data }">
                        <div v-if="slot && slot != 'item.blocked'" class="fill" @click="view(data.item)">
                            {{ getSlotVal(slot, data) }}
                        </div>
                    </template>
                    <template v-slot:item.blocked="{ data }">
                        <v-switch color="primary"
                                  :disabled="loadingItem == data.item.id"
                                  :loading="loadingItem == data.item.id"
                                  v-model="data.item.blocked"
                                  @change="() => toggleBlock(data.item)"></v-switch>
                    </template>

                    <template v-slot:header="{ props }">
                        <div v-for="head in props.headers" class="admin-user-row-header__name">
                            {{ head.text.toUpperCase() }}
                        </div>
                    </template>

                    <!-- <template v-slot:item.created_at="{ data }" >
                        <span v-date-time="data.item.created_at"></span>
                    </template> -->
                </resource>
            </div>
        </div>

        <div :class="'content-info ' + (viewItem ? 'show-info' : '')" v-if="viewItem">
            <div class="top-box">
                <div class="close-btn btn__not-bg" @click="closeView"><i class="icon-times"></i></div>
                <h3>Информация</h3>
            </div>

            <div class="user-info-block">
                <div class="user-info-block__avatar__img" style="background-image: url('/img/user.jpeg')"></div>
                <div class="user-info-block__name">
                    <span class="chat_cart__name">{{ viewItem.name }}</span>

                    <span  v-if="!!viewItem.blocked" class="chat_cart__user-block tooltipe-hover"><i class="icon-padlock"></i> <span
                        class="tooltipe">Заблокирован</span></span>

                    <span class="chat_cart__no-authorize tooltipe-hover"><i class="icon-user-exclamation"></i> <span
                        class="tooltipe">Не авторизован</span></span>

                </div>
                <div class="user-info-block__status-user">Не авторизованный пользователь</div>
                <div class="user-info-block__send-sms">Отправить СМС с приглашением</div>

                <div class="user-info-block__button-edit">
                    <button class="btn-round tooltipe-hover" @click="viewAsUser(viewItem)"><i class="icon-eye"></i> <span class="tooltipe">Просмотреть аккаунт</span>
                    </button>
                    <button class="btn-round tooltipe-hover" @click="edit(viewItem)"><i class="icon-pen"></i> <span class="tooltipe">Редактировать аккаунт</span>
                    </button>
                    <button v-if="!!viewItem.blocked" class="btn-round tooltipe-hover" @click="block(viewItem)"><i class="icon-lock-open"></i> <span class="tooltipe">Разблокировать аккаунт</span>
                    </button>
                    <button class="btn-round user-trash tooltipe-hover" @click="del(viewItem)"><i class="icon-trash-alt"></i> <span
                        class="tooltipe">Удалить аккаунт</span></button>
                </div>
                <div class="user-info-block__active-button btn__not-bg"><i class="icon-ellipsis-v"></i></div>
            </div>

            <div class="user-contact-block">
                <div class="user-contact-block__item">
                    <div class="user-contact-block__title">Телефон</div>
                    <div class="user-contact-block__text">
                        <div>{{ viewItem.number }} <span class="info-label tooltipe-hover"><i class="icon-info"></i> <span
                            class="tooltipe">Это основной номер телефона, с помощью которого будет происходить авторизация пользователя в системе</span></span>
                        </div>
                        <div>{{ viewItem.number }}</div>
                    </div>
                </div>
                <div class="user-contact-block__item"><span class="user-contact-block__title">E-mail</span><span
                    class="user-contact-block__text">{{ viewItem.email }}</span></div>
                <div class="user-contact-block__item"><span class="user-contact-block__title">Должность</span><span
                    class="user-contact-block__text">{{ viewItem.position }}</span></div>
                <div class="user-contact-block__item"><span class="user-contact-block__title">Отдел</span><span
                    class="user-contact-block__text">{{ viewItem.department }}</span></div>
                <div class="user-contact-block__item"><span class="user-contact-block__title">СНИЛС</span><span
                    class="user-contact-block__text">{{ viewItem.snils }}</span></div>
            </div>
        </div>
    </div>
</template>

<style scoped>
.fill {
    /*position: absolute;
    width: 100%;
    height: 100%;*/
}
</style>

<script>
export default {
    data() {
        return {
            loadingItem: null,
            tableSlots: ['item.blocked', 'item.id', 'item.name', 'item.position', 'item.department', 'item.email', 'item.number'],
            viewItem: null,
        };
    },
    components: {
        'resource': require('./components/UserResource.vue').default,
        'import': require('./components/UserImport.vue').default,
    },
    methods: {
        view(item) {
            this.viewItem = item;
        },
        edit(item) {
            this.$refs.list.edit(item);
        },
        del(item) {
            this.$refs.list.confirmDelete(item);
        },
        block(item) {
            this.toggleBlock(item);
        },
        closeView() {
            this.viewItem = null;
        },
        getSlotVal(slot = '', data) {
            return eval('data.' + slot);
        },
        toggleBlock(item) {
            this.loadingItem = item.id;
            this.axios.put('user/' + item.id + '/block')
                .catch(error => {
                    console.log(error);
                    bus.$emit('error-alert', 'Ошибка');
                })
                .finally(() => {
                    this.loadingItem = null;
                });
        },
        viewAsUser(item) {
            this.$helpers.viewAsUser(this, item);
        },
    },
}
</script>
