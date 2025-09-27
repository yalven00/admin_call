<template>
    <div class="top-box">
        <div class="tob-box__row tob-box__row__task">
            <div class="tob-box__task-list">
                <h2>Задачи</h2>

                <v-menu offset-y>
                    <template v-slot:activator="{ on, attrs }">
                        <v-btn
                            text
                            x-small
                            v-bind="attrs"
                            v-on="on"
                        >
                            {{ namePage }}
                        </v-btn>
                    </template>

                    <v-list>
                        <v-list-item
                            v-for="(item, index) in pages"
                            :key="index"
                            link
                            @click="() => viewPage(item.route)"
                        >
                            <span class="chat_cart__active_menu__item">{{ item.name }}</span>
                        </v-list-item>
                    </v-list>
                </v-menu>

                <div class="top-info-group-button">
                    <button @click="() => openPageAdd()" class="btn-round"><i class="icon-plus"></i></button>
                </div>
            </div>
            <div class="type-show-task">

                <!--                <button class="btn__not-bg-color type-show-list"></button>-->
                <router-link class="btn__not-bg-color type-show-list" data-type="card" to="/tasks/list"><i
                    class="icon-list-ul"></i>Список
                </router-link>

                <!--                <button class="btn__not-bg-color type-show-user__list type-show-list" data-type="row"><i class="icon-canban"></i>Канбан-доска</button>-->
                <router-link class="btn__not-bg-color type-show-user__list type-show-list" data-type="row"
                             to="/tasks/kanban"><i class="icon-canban"></i>Канбан-доска
                </router-link>

                <!--                <button class="btn__not-bg-color type-show-user__list type-show-list" data-type="row"><i class="icon-gant"></i>Гант</button>-->
                <router-link class="btn__not-bg-color type-show-user__list type-show-list" data-type="row"
                             to="/tasks/gant"><i class="icon-icon-gant"></i>Гант
                </router-link>

            </div>
        </div>
        <v-dialog
            v-model="showFormAddTask"
            persistent
            width="auto"
            transition="dialog-bottom-transition"
            @keydown.esc="showFormAddTask = false"
        >
            <task-form
                @close-form-modal="showFormAddTask = false"/>
        </v-dialog>
        <v-dialog
            v-model="showFormAddSprint"
            persistent
            width="auto"
            transition="dialog-bottom-transition"
            @keydown.esc="showFormAddSprint = false"
        >
            <sprint-form
                @close-form-modal="showFormAddSprint = false"/>
        </v-dialog>
    </div>
</template>

<script>
import TaskForm from "@/pages/tasks/task/components/Form";
import SprintForm from "@/pages/tasks/sprint/components/Form";

export default {
    components: {
        TaskForm,
        SprintForm,
    },
    data() {
        return {
            showFormAddTask: false,
            showFormAddSprint: false,
            pages: [
                {
                    name: 'Все',
                    route: 'tasks-list',
                    routes: [
                        'tasks-list',
                        'tasks-kanban',
                    ],
                },
                {
                    name: 'По спринтам',
                    route: 'tasks-sprint',
                    routes: [
                        'tasks-sprint'
                    ],
                },
            ]
        };
    },
    computed: {
        namePage() {
            const route = this.$route.name;
            const page = this.pages.filter(item => item.routes.indexOf(route) > -1);
            return page.length > 0 ? page[0].name : '';
        },
    },
    methods: {
        viewPage(to) {
            this.$router.push({name: to});
        },
        openPageAdd() {
            const route = this.$route.name;
            const page = this.pages.filter(item => item.routes.indexOf(route) > -1);
            if (page.length > 0) {
                switch (page[0].route) {
                    case 'tasks-list':
                        this.showFormAddTask = true;
                        this.showFormAddSprint = false;
                        break;
                    case 'tasks-sprint':
                        this.showFormAddTask = false;
                        this.showFormAddSprint = true;
                        break;
                }
            }
        },
    }
};
</script>
