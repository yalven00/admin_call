<template>
    <div class="overlay-modal" v-if="modal" v-show="!hide">
        <div class="modal">
            <group-save v-if="modal=='group-save'" :modal-data="data" />
            <members-save v-if="modal=='members-save'" :modal-data="data" />
            <record-message v-if="modal=='record-message'" :modal-data="data" />
        </div>
        <call v-if="modal=='call'" :modal-data="data" />
        <rec-play-message v-if="modal=='rec-play-message'" :modal-data="data" />
    </div>
</template>

<script>
    export default {
        data: () => ({
            modal: null,
            data: null,
            hide: false,
        }),
        components: {
            'group-save': require('@/pages/chat/modals/GroupSave.vue').default,
            'members-save': require('@/pages/chat/modals/MembersSave.vue').default,
            'call': require('@/pages/chat/modals/Call.vue').default,
            'rec-play-message': require('@/pages/chat/modals/RecPlayMessage.vue').default,
            'record-message': require('@/pages/chat/modals/RecordMessage.vue').default,
        },
        mounted(){
            let that = this;
            bus.$on('show-modal', function (data) {
                that.modal = data?.modal;
                that.data = data?.data;
                that.$emit('openModal', data);
                that.$store.commit('modal', data);
            });
            bus.$on('hide-modal', function () {
                that.modal = null;
                that.data = null;
                that.$emit('openModal', null);
                that.$store.commit('modal', null);
            });
            bus.$on('hide-call', function (hide = true) {
                that.hide = hide;
            });
        },
    }
</script>
