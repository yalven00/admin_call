<template>
    <div class="task-filter-line">
        <div class="task-filter-line__left-block">
            <div class="btn-active-menu">
                <v-menu offset-y
                        :close-on-content-click="false"
                >
                    <template v-slot:activator="{ on, attrs }">
                        <span v-bind="attrs"
                              v-on="on" class="btn-filter btn__not-bg-color">Моя роль</span>
                    </template>
                    <v-list>
                        <v-list-item
                            v-for="(item, index) in roles"
                            :key="item.id"
                            class="dropdown-block__item checkbox">
                            <input type="checkbox" class="cb" :id="'f1_check_' + index">
                            <label @click="() => setRole(item.id)" :for="'f1_check_' + index">{{ item.name }}</label>
                        </v-list-item>
                    </v-list>
                </v-menu>
            </div>

            <div class="btn-active-menu">
                <v-menu offset-y>
                    <template v-slot:activator="{ on, attrs }">
                        <span v-bind="attrs"
                              v-on="on" class="btn-filter btn__not-bg-color">Все типы</span>
                    </template>

                    <v-list>
                        <v-list-item
                            v-for="(item, index) in types"
                            :key="item.id"
                            link
                            @click="() => setType(item.id)"
                        >
                            <v-list-item-icon>
                                <i :class="item.iconClass"></i>
                            </v-list-item-icon>
                            <v-list-item-title :class="item.itemClass">
                                {{ item.name }}
                            </v-list-item-title>
                        </v-list-item>
                    </v-list>
                </v-menu>
            </div>

            <div class="btn-active-menu">
                <v-menu offset-y>
                    <template v-slot:activator="{ on, attrs }">
                        <span v-bind="attrs"
                              v-on="on" class="btn-filter btn__not-bg-color">Статус</span>
                    </template>

                    <v-list>
                        <v-list-item
                            v-for="(item, index) in statuses"
                            :key="item.id"
                            link
                            @click="() => setStatus(item.id)"
                        >
                            <v-list-item-icon>
                                <i :class="item.iconClass"></i>
                            </v-list-item-icon>
                            <v-list-item-title :class="item.itemClass">
                                {{ item.name }}
                            </v-list-item-title>
                        </v-list-item>
                    </v-list>
                </v-menu>
            </div>

            <div class="btn-active-menu">
                <v-menu offset-y>
                    <template v-slot:activator="{ on, attrs }">
                        <span v-bind="attrs"
                              v-on="on" class="btn-filter btn__not-bg-color">Приоритет</span>
                    </template>
                    <v-list>
                        <v-list-item
                            v-for="(item, index) in priorities"
                            :key="item.id"
                            link
                            @click="() => setPriority(item.id)"
                        >
                            <v-list-item-icon>
                                <i :class="item.iconClass"></i>
                            </v-list-item-icon>
                            <v-list-item-title :class="item.itemClass">
                                {{ item.name }}
                            </v-list-item-title>
                        </v-list-item>
                    </v-list>
                </v-menu>
            </div>

            <div class="btn-active-menu">
                <div class="btn-filter btn__not-bg-color">Дедлайн <i class="icon-angle-down"></i></div>
            </div>

            <div class="btn-active-menu">
                <div class="btn-filter btn__not-bg-color">Еще <i class="icon-angle-down"></i></div>
            </div>

            <form action="" class="search-form">
                <i class="icon-search icons-search"></i>
                <input v-model="searchTitle" @blur="searchByTitle" type="text" name="search" class="inpt-search"
                       placeholder="Введите поисковый запрос">
                <span class="search-clean">
                                <i class="icon-times icons-search"></i>
                            </span>
            </form>

            <div class="clean-filter" v-if="isShowResetFilter" @click="() => resetFilter()"><i class="icon-times"></i>Сбросить
                все
            </div>
        </div>

        <div class="control-list-task tooltip-available">
            <div class="hierarchy-btn active">
                <div class="hierarchy-btn__info">
                    <label class="switch">
                        <input type="checkbox" checked>
                        <span class="slider round"></span>
                    </label>

                    <v-switch
                        v-if="false"
                        v-model="showHierarchy"
                    ></v-switch>

                    <span>Показать всю иерархию</span>
                    <span class="info-label tooltipe-hover" data-tooltip="info-hierarchy"><i class="icon-info"></i></span>
                </div>
                <button class="btn__not-bg show-hierarchy"><i class="icon-hierarchy"></i></button>
            </div>
            <v-tooltip bottom>
                <template v-slot:activator="{ on, attrs }">
                    <button class="btn__not-bg"><i class="icon-not-hierarchy"></i></button>
                </template>
                <span>
                    В режиме просмотра будут показаны задачи, связанные с Вашими, в которых вы не участвуете:
                    <ul>
                        <li>Все задачи ниже по иерархии</li>
                        <li>Одна задача выше по иерархии</li>
                    </ul>
                </span>
            </v-tooltip>

        </div>
    </div>
</template>

<script>
import {
    STATUSES_LIST,
    PRIORITIES_LIST,
    TYPES_LIST,
    ROLES_LIST,
} from "@/store/modules/task/consts";

const has = Object.prototype.hasOwnProperty;

function initialState() {
    return {
        filters: {},
        selectedRoles: [],
        searchTitle: '',
        isShowResetFilter: false,
        showHierarchy: false,
    };
}

export default {
    data() {
        return initialState();
    },
    beforeDestroy() {
        //this.resetFilter();
    },
    computed: {
        roles() {
            return ROLES_LIST;
        },
        types() {
            return TYPES_LIST;
        },
        statuses() {
            return STATUSES_LIST;
        },
        priorities() {
            return PRIORITIES_LIST;
        },
    },
    watch: {},
    methods: {
        searchByTitle: function () {
            if (this.searchTitle === '' || this.searchTitle.length >= 3) { // todo согласовать
                this.filters.title = this.searchTitle;
                this.filter();
            }
        },
        filter: function () {
            this.isShowResetFilter = true;
            //this.setFilterData(this.filters);
            this.$emit('filters', this.filters);
        },
        resetFilter: function () {
            Object.assign(this.$data, initialState());
            this.filter();
            this.isShowResetFilter = false;
        },
        setType: function (type) {
            this.filters.type = type;
            this.filter();
        },
        setStatus: function (status) {
            this.filters.status = status;
            this.filter();
        },
        setPriority: function (priority) {
            this.filters.priority = priority;
            this.filter();
        },
        setRole: function (role) {
            const index = this.selectedRoles.map(e => e.id).indexOf(role);
            if (index === -1) {
                this.selectedRoles.push({id: role});
            } else {
                this.selectedRoles.splice(this.selectedRoles.indexOf(index), 1);
            }

            this.filters.role = this.selectedRoles.length ? this.selectedRoles.map(r => r.id) : '';
            this.filter();
        },
    },
};
</script>
