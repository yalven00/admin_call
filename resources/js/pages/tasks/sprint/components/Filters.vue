<template>
    <div class="task-filter-line__left-block" >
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
            <div class="btn-filter btn__not-bg-color">Еще <i class="icon-angle-down"></i></div>
        </div>
    </div>
</template>

<script>
import {
    PRIORITIES_LIST,
    TYPES_LIST,
    ROLES_LIST,
} from "@/store/modules/task/consts";

import {mapActions, mapGetters} from 'vuex';

function initialState() {
    return {
        filters: {},
        selectedRoles: [],
        searchTitle: '',
        isShowResetFilter: false,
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
        priorities() {
            return PRIORITIES_LIST;
        },
    },
    watch: {},
    methods: {
        ...mapActions({
            setFilterData: 'task/setFilterData',
        }),
        filter: function () {
            this.isShowResetFilter = true;
            // this.setFilterData(this.filters);
            this.$emit('filters', this.filters); // todo сделать так везде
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
