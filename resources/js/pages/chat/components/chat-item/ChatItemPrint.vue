<template>
    <div>
        <div class="chat_cart chat_cart__message" v-for="( printer, km ) in printers" :key="km">
            <div class="chat_cart__avatar">
                <div class="chat_cart__avatar__img" :style="{backgroundColor: $helpers.colorFromString(printer.name)}">{{ $helpers.firstChar(printer.name) }}</div>
            </div>
            <div class="chat_cart__avatar__description">
                <div class="chat_cart__avatar__name">
                    <span class="chat_cart__name writing"><i>{{ printer.name }} Печатает...</i></span>
                </div>
            </div>
        </div>
    </div>
</template>

<style scoped>
.message-call__end {
  border-color: #59CD8C;
}
.chat_cart__name.writing {
    max-width: unset;
}
</style>

<script>
import { mapGetters, mapState, mapActions } from 'vuex'
export default {
    props: ['room', 'members'],
    data: () => ({
        printers: {},
        sbEventSubscription: null,
    }),
    mounted() {
        this.matrixClient.on("RoomMember.typing", (event, member) => {
            if (member.userId == this.user.matrix_user) {
                return;
            }
            if (member.typing) {
                this.$set(this.printers, member.userId, member);
            }
            else {
                this.$delete(this.printers, member.userId);
            }
            //console.log(this.printers);
        });
    },
    computed: {
        ...mapGetters({
            user: 'user',
            matrixClient: 'matrixClient',
        }),
    },
    watch: {
        printers() {
            this.$emit('printing', !!Object.keys(this.printers).length);
        },
    },
}
</script>
