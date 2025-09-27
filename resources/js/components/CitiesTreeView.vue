<template>
    <div>
        <div>
            <v-checkbox
                v-model="showInActive"
                label="Показывать во всех активных городах"
                :false-value=0
                :true-value=1
            ></v-checkbox>
        </div>
        <div v-if="showInActive === 0">
            <a href="#" @click="selectAll()">Выбрать все</a>
            <a href="#" @click="clearAll()">Очистить все</a>
            <v-treeview
                selectable
                :items="citiesList"
                item-children="cities"
                v-model="citiesSelected"
            ></v-treeview>
        </div>

    </div>
</template>

<script>
export default {
    name: "CitiesTreeView",
    props: ['selected','show_in_active'],
    data: () => ({
        citiesList: [],
        citiesSelected: [],
        cityIds: [],
        showInActive: 0,

    }),
    created() {
        this.showInActive = this.show_in_active ? this.show_in_active : 0;
        this.loadCitiesList();
    },
    watch: {
        citiesSelected() {
            if (this.citiesSelected !== this.selected) {
                this.$emit('changed', this.citiesSelected)
            }
        },
        showInActive() {
            this.$emit('showOnActiveChanged', this.showInActive)
        }
    },
    methods: {
        loadCitiesList() {
            this.axios.get('cities/list-by-region')
                .then(response => {
                    this.citiesList = response.data;
                    //Модифицируем id регионов, чтобы исключить совпадения с id городов
                    this.citiesList.forEach((region) => {
                        region.id = region.id+10000000;
                    });
                    this.citiesSelected = this.selected;
                });
        },
        clearAll() {
            this.citiesSelected = [];
        },
        selectAll() {
            this.cityIds = [];
            this.citiesList.forEach((region) => {
                let regionIds = region.cities.map(function(city) {
                    return city.id;
                });
                this.cityIds = this.cityIds.concat(regionIds);
            });
            this.citiesSelected = this.cityIds;
        },


    },
}
</script>

<style scoped>

</style>
