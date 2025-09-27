<template>
    <div class="comment-task-area">
        <div class="comment-task-area__filter">
            <span>Показывать</span>
            <div class="btn-active-menu">
                <div class="btn-type-task">комментарии и действия <i class="icon-angle-down"></i></div>
                <ul class="chat_cart__active_menu">
                    <li class="chat_cart__active_menu__item">только комментарии</li>
                    <li class="chat_cart__active_menu__item">комментарии и действия</li>
                </ul>
            </div>
        </div>

        <div class="block-box block-message-content__start answer-list">
            <div class="block-message-content__scroll">
                <div v-for="comment in comments" class="chat_cart chat_cart__message">

                    <chat-avatar :user="comment.user"/>

                    <div class="chat_cart__avatar__description">
                        <div class="chat_cart__avatar__name">
                            <span class="chat_cart__name">{{ comment.user.name_surname }}</span>
                            <span class="chat_cart__time">{{ comment.created_at }}</span></div>
                        <div class="chat_cart__avatar__message"> {{ comment.text_comment }}</div>
                    </div>

                    <div class="chat_cart__active-btn">
                        <button class="btn__not-bg"><i class="icon-share"></i></button>

                        <v-menu offset-y v-if="comment.is_author">
                            <template v-slot:activator="{ on, attrs }">
                                <button v-bind="attrs"
                                        v-on="on" class="btn__not-bg"><i class="icon-ellipsis-v"></i>
                                </button>
                            </template>
                            <v-list>
                                <v-list-item
                                    link
                                    @click="() => edit(comment.id)"
                                >
                                    Редактировать
                                </v-list-item>
                                <v-list-item
                                    link
                                    @click="() => remove(comment.id)"
                                >
                                    Удалить
                                </v-list-item>
                            </v-list>
                        </v-menu>

                        <!--                        <div class="btn__not-bg btn-active-menu"><i class="icon-ellipsis-v"></i>-->
                        <!--                            <ul class="chat_cart__active_menu">-->
                        <!--                                <li class="chat_cart__active_menu__item">Копировать</li>-->
                        <!--                                <li class="chat_cart__active_menu__item">Редактировать</li>-->
                        <!--                                <li class="chat_cart__active_menu__item remove">Удалить</li>-->
                        <!--                            </ul>-->
                        <!--                        </div>-->
                        <button class="btn__not-bg active-btn">
                            <i class="icon-star-color"></i>
                        </button>
                    </div>
                </div>

                <div class="action-item">
                    <div class="action-item-description">
                        <i class="icon-info"></i>
                        <div class="chat_cart__avatar__name">
                            <span class="chat_cart__name">Владислав Петров</span>
                        </div>
                        <div class="action-item-name">
                            назначил себя исполнителем
                        </div>
                        <span class="chat_cart__time">12:56</span>
                    </div>
                </div>

                <div class="action-item">
                    <div class="action-item-description">
                        <i class="icon-info"></i>
                        <div class="chat_cart__avatar__name">
                            <span class="chat_cart__name">Владислав Петров</span>
                        </div>
                        <div class="action-item-name">
                            изменил сроки задачи
                        </div>
                        <span class="chat_cart__time">12:56</span>
                    </div>
                    <div class="action-item-more-info">
                        <div class="change-date">
                            <div class="change-date__old">18.02.2022 в 16:00</div>
                            <i class="icon-angle-right"></i>
                            <div class="change-date__new">19.02.2022 в 16:00</div>
                        </div>
                    </div>
                </div>

                <div class="action-item">
                    <div class="action-item-description">
                        <i class="icon-info"></i>
                        <div class="chat_cart__avatar__name">
                            <span class="chat_cart__name">Владислав Петров</span>
                        </div>
                        <div class="action-item-name">
                            изменил сроки задачи
                        </div>
                        <span class="chat_cart__time">12:56</span>
                    </div>
                    <div class="action-item-more-info">
                        <div class="chat_cart__file">
                            <div data-type-file="pdf" class="chat_cart__file__type">pdf</div>
                            <div class="chat_cart__file__name">Важный файл.pdf</div>
                            <div class="chat_cart__file__size">127 KB</div>
                            <div class="chat_cart__file__tool"><span
                                class="file__tool-item file__close btn__not-bg"><i class="icon-times"></i></span>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="chat_cart chat_cart__active chat_cart__message">
                    <div class="chat_cart__avatar">
                        <div class="chat_cart__avatar__img yellow"
                             style="background-image: url('/img/user.jpeg')"></div>
                    </div>

                    <div class="chat_cart__avatar__description">
                        <div class="chat_cart__avatar__name">
                            <span class="chat_cart__name">Анастасия Павлова</span>
                            <span class="chat_cart__time">12:48</span></div>
                        <div class="chat_cart__avatar__message">Представьте, что вам больше не нужно описывать
                            детали проекта третьей стороне и объяснять все процессы. Вы мгновенно делитесь планом,
                            на котором все действительно легко понять. Без создания аккаунта. Да, с DLS это очень
                            просто. Вы мгновенно делитесь планом, на котором все действительно легко понять. Без
                            создания аккаунта. Да, с DLS это очень просто. Вы мгновенно делитесь планом, на котором
                            все действительно легко понять. Без создания аккаунта. Да, с DLS это очень просто.
                        </div>
                        <div class="chat_cart__more-message">Показать полностью <i class="icon-angle-down"></i>
                        </div>

                    </div>

                    <div class="chat_cart__active-btn">
                        <button class="btn__not-bg"><i class="icon-share"></i></button>
                        <div class="btn__not-bg btn-active-menu"><i class="icon-ellipsis-v"></i>
                            <ul class="chat_cart__active_menu">
                                <li class="chat_cart__active_menu__item">Копировать</li>
                                <li class="chat_cart__active_menu__item">Редактировать</li>
                                <li class="chat_cart__active_menu__item remove">Удалить</li>
                            </ul>
                        </div>
                        <button class="btn__not-bg"><i class="icon-star"></i></button>
                    </div>
                </div>

                <div class="chat_cart chat_cart__message">
                    <div class="chat_cart__avatar">
                        <div class="chat_cart__avatar__img yellow"
                             style="background-image: url('/img/user.jpeg')"></div>
                    </div>

                    <div class="chat_cart__avatar__description">
                        <div class="chat_cart__avatar__name">
                            <span class="chat_cart__name">Анастасия Павлова</span>
                            <span class="chat_cart__time">12:48</span></div>
                        <div class="chat_cart__avatar__message">Представьте, что вам больше не нужно описывать
                            детали проекта третьей стороне и объяснять все процессы. Вы мгновенно делитесь планом,
                            на котором все действительно легко понять
                        </div>
                    </div>

                    <div class="chat_cart__active-btn">
                        <button class="btn__not-bg"><i class="icon-share"></i></button>
                        <div class="btn__not-bg btn-active-menu"><i class="icon-ellipsis-v"></i>
                            <ul class="chat_cart__active_menu">
                                <li class="chat_cart__active_menu__item">Копировать</li>
                                <li class="chat_cart__active_menu__item">Редактировать</li>
                                <li class="chat_cart__active_menu__item remove">Удалить</li>
                            </ul>
                        </div>
                        <button class="btn__not-bg"><i class="icon-star"></i></button>
                    </div>
                </div>

                <div class="chat_cart chat_cart__message">
                    <div class="chat_cart__avatar">
                        <div class="chat_cart__avatar__img yellow">M</div>
                    </div>

                    <div class="chat_cart__avatar__description">
                        <div class="chat_cart__avatar__name">
                            <span class="chat_cart__name">Максим Михайлов-Скворцов</span>
                            <span class="chat_cart__time">12:48</span></div>
                        <div class="chat_cart__avatar__message">Представьте, что вам больше не нужно описывать
                            детали проекта третьей стороне и объяснять все процессы. Вы мгновенно делитесь планом,
                            на котором все действительно легко понять
                        </div>
                    </div>

                    <div class="chat_cart__active-btn">
                        <button class="btn__not-bg"><i class="icon-share"></i></button>
                        <div class="btn__not-bg btn-active-menu"><i class="icon-ellipsis-v"></i>
                            <ul class="chat_cart__active_menu">
                                <li class="chat_cart__active_menu__item">Копировать</li>
                                <li class="chat_cart__active_menu__item">Редактировать</li>
                                <li class="chat_cart__active_menu__item remove">Удалить</li>
                            </ul>
                        </div>
                        <button class="btn__not-bg"><i class="icon-star"></i></button>
                    </div>
                </div>

                <div class="chat_cart chat_cart__message">
                    <div class="chat_cart__avatar">
                        <div class="chat_cart__avatar__img yellow"
                             style="background-image: url('/img/user.jpeg')"></div>
                    </div>

                    <div class="chat_cart__avatar__description">
                        <div class="chat_cart__avatar__name">
                            <span class="chat_cart__name">Анастасия Павлова</span>
                            <span class="chat_cart__time">12:56</span></div>
                        <div class="chat_cart__avatar__message">У меня появилась гениальная идея для задачи</div>
                        <div class="chat_cart__message-forward">
                            <a href="dls-one.com">dls-one.com</a>
                            <div class="chat_cart__message-link__title">Индивидуальная экосистема вашей компании.
                            </div>
                            <div class="chat_cart__message-link__description">На данный момент существует множество
                                готовых решений ПО, решающих локальные задачи. Их минус состоит в том, что они
                                разрабатываются для общей аудитории и...
                            </div>
                        </div>
                    </div>

                    <div class="chat_cart__active-btn">
                        <button class="btn__not-bg"><i class="icon-share"></i></button>
                        <div class="btn__not-bg btn-active-menu"><i class="icon-ellipsis-v"></i>
                            <ul class="chat_cart__active_menu">
                                <li class="chat_cart__active_menu__item">Копировать</li>
                                <li class="chat_cart__active_menu__item">Редактировать</li>
                                <li class="chat_cart__active_menu__item remove">Удалить</li>
                            </ul>
                        </div>
                        <button class="btn__not-bg"><i class="icon-star"></i></button>
                    </div>
                </div>

                <div class="chat_cart chat_cart__message">
                    <div class="chat_cart__avatar">
                        <div class="chat_cart__avatar__img yellow"
                             style="background-image: url('/img/user.jpeg')"></div>
                    </div>

                    <div class="chat_cart__avatar__description">
                        <div class="chat_cart__avatar__name">
                            <span class="chat_cart__name">Анастасия Павлова</span>
                            <span class="chat_cart__time">12:56</span></div>
                        <div class="chat_cart__avatar__message">У меня появилась гениальная идея для задачи</div>
                        <div class="chat_cart__message-forward">
                            <div class="chat_cart chat_cart__message">
                                <div class="chat_cart__avatar__description">
                                    <div class="chat_cart__avatar__name"><i class="icon-share"></i> Анастасия
                                        Павлова <span class="chat_cart__time">12:56</span></div>
                                    <div class="chat_cart__avatar__message">Представьте, что вам больше не нужно
                                        описывать детали проекта третьей стороне и объяснять все процессы. Вы
                                        мгновенно делитесь планом, на котором все действительно легко понять. Без
                                        создания аккаунта. Да, с DLS это очень просто. Вы мгновенно делитесь планом
                                        Без создания аккаунта. Да, с DLS это очень просто.
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="chat_cart__active-btn">
                        <button class="btn__not-bg"><i class="icon-share"></i></button>
                        <div class="btn__not-bg btn-active-menu"><i class="icon-ellipsis-v"></i>
                            <ul class="chat_cart__active_menu">
                                <li class="chat_cart__active_menu__item">Копировать</li>
                                <li class="chat_cart__active_menu__item">Редактировать</li>
                                <li class="chat_cart__active_menu__item remove">Удалить</li>
                            </ul>
                        </div>
                        <button class="btn__not-bg"><i class="icon-star"></i></button>
                    </div>
                </div>

                <div class="chat_cart chat_cart__message">
                    <div class="chat_cart__avatar">
                        <div class="chat_cart__avatar__img yellow"
                             style="background-image: url('/img/user.jpeg')"></div>
                    </div>

                    <div class="chat_cart__avatar__description">
                        <div class="chat_cart__avatar__name">
                            <span class="chat_cart__name">Анастасия Павлова</span>
                            <span class="chat_cart__time">12:56</span></div>
                        <div class="chat_cart__avatar__message">У меня появилась гениальная идея для задачи</div>
                        <div class="chat_cart__message-file">

                        </div>
                    </div>

                    <div class="chat_cart__active-btn">
                        <button class="btn__not-bg"><i class="icon-share"></i></button>
                        <div class="btn__not-bg btn-active-menu"><i class="icon-ellipsis-v"></i>
                            <ul class="chat_cart__active_menu">
                                <li class="chat_cart__active_menu__item">Копировать</li>
                                <li class="chat_cart__active_menu__item">Редактировать</li>
                                <li class="chat_cart__active_menu__item remove">Удалить</li>
                            </ul>
                        </div>
                        <button class="btn__not-bg"><i class="icon-star"></i></button>
                    </div>
                </div>

            </div>
        </div>

    </div>
</template>

<script>
import ChatAvatar from "@/components/chat/ChatAvatar.vue";

export default {
    name: 'comments',
    components: {
        ChatAvatar
    },
    data() {
        return {};
    },
    props: {
        comments: Array
    },
    computed: {
    },
    methods: {
        remove(commentId) {
            alert(commentId);
        },
        edit(commentId) {
            alert(commentId);
        },
    },
};
</script>

<style scoped>

</style>
