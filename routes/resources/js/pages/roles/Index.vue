<template>
    <resource :table-slots="tableSlots">
        <template v-slot:item.created_at="{ data }">
            <span v-date-time="data.item.created_at"></span>
        </template>
    </resource>
</template>

<script>
    export default {
        data() {
            return {
                loadingItem: null,
                tableSlots: ['item.created_at'],
            };
        },
        components: {
            'resource': require('./components/RoleResource.vue').default,
        },
    }
</script>
