<template>
    <div class="chat_cart__avatar" :class="avatarClass" :title="user.name">
        <div class="chat_cart__avatar__img" style="/*background-image: url('img/user.jpeg')*/" :style="{backgroundColor: $helpers.colorFromString(user.name)}">{{ $helpers.firstChar(user.name) }}</div>
    </div>
</template>

<script>
import { mapGetters } from 'vuex'
export default {
    props: ['user', 'addedClass'],
    data: () => ({
        avatarClass: {},
    }),
    mounted() {
        this.$set(this.avatarClass, this.addedClass, true);
        if (this.user.user) {
            this.$set(this.avatarClass, 'online', this.user.user?.presence == 'online');
            this.user.user.on('User.presence', (event, user) => {
                this.$set(this.avatarClass, 'online', user.presence == 'online');
            });
        }
    },
    beforeDestroy(){
        if (this.user.user) {
            this.user.user.removeAllListeners('User.presence');
        }
    },
    computed: {
        ...mapGetters({
            online: 'online',
        }),
    },
    watch: {
        online() {
            this.$set(this.avatarClass, 'online', !!this.online?.[this.user.id]?.active);
        },
    },
}
</script>
