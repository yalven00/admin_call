<template>
    <span :class="spanClass || spanClass === '' ? spanClass : 'time__call'">{{ time }}</span>
</template>

<script>
export default {
    props: ['spanClass', 'startedAt'],
    data: () => ({
        time: null,
        timer: null,
    }),
    mounted() {
        this.reloadTimer();
    },
    beforeDestroy(){
        clearTimeout(this.timer);
    },
    methods: {
        reloadTimer(wait = 1000) {
            let createdAt = (new Date(this.startedAt)).getTime();
            if (this.timer) {
                clearTimeout(this.timer);
            }
            this.timer = setInterval(() => {
                let timeDiff = (new Date()).getTime() - createdAt;
                let seconds = parseInt((timeDiff / 1000) % 60);
                let minutes = parseInt(((timeDiff - seconds * 1000) / 60000) % 60);
                let hours = parseInt((timeDiff - minutes * 60000) / 3600000);
                this.time = '' + (hours ? (hours > 10 ? hours : '0' + hours) + ':' : '') + (minutes > 9 ? minutes : '0' + minutes) + (hours ? '' : ':' + (seconds > 9 ? seconds : '0' + seconds));
                if (hours && wait == 1000) {
                    clearTimeout(this.timer);
                    this.reloadTimer(60000);
                }
            }, wait);
        },
    },
};
</script>