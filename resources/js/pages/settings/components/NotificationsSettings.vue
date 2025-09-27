<template>
    <v-sheet>
        <v-form ref="form">
            <v-combobox
                    v-for="item in mailGroupsList"
                    :key="item.key"
                    v-model="settings[item.key]"
                    :items="settings[item.key]"
                    :label="item.label"
                    multiple
                    chips
                    :loading="loading"
            ></v-combobox>
        </v-form>
        <v-spacer></v-spacer>
        <v-btn color="primary darken-1" @click="save">Сохранить</v-btn>
    </v-sheet>
</template>

<script>
    export default {
        extends: require('@/components/abstract/Settings.vue').default,
        data: () => ({
            mailGroups: {
                'all_emails': "Список E-mail, на которые отправляются все письма",
            },
        }),
        computed: {
            mailGroupsList() {
                let list = [];
                _.forOwn(this.mailGroups, (label, key) => {
                    list.push({key, label})
                });
                return list;
            }
        },
    }
</script>
