export default {
    data: () => ({
        played: false,
        player: null,
        intervalTimer: null,
        currentTime: '00:00',
        duration: '00:00',
        preview: null,
    }),
    created() {
        this.ref = 'player-' + this._uid;
        this.previewRef = 'preview-' + this._uid;
    },
    mounted() {
        this.player = this.$refs[this.ref];
        this.player.onloadeddata = () => {
            this.duration = this.timeFormat(this.player.duration);
            if (this.player.tagName == 'VIDEO') {
                let canvas = this.$refs[this.previewRef];
                let context = canvas.getContext("2d");
                context.drawImage(this.player, 0, 0, this.player.videoWidth, this.player.videoHeight);
                //this.preview = canvas.toDataURL();
            }
        };
        this.player.addEventListener('play', () => {
            this.intervalTimer = setInterval(() => {
                this.currentTime = this.timeFormat(this.player.currentTime)
            }, 1000);
        });
        this.player.addEventListener('pause', () => {
            this.played = false;
            setTimeout(() => {clearInterval(this.intervalTimer);}, 1000);
        });
    },
    methods: {
        timeFormat(seconds) {
            return (new Date(Math.ceil(seconds) * 1000)).toLocaleTimeString('ru', Object.assign(seconds >= 60 * 60 ? {hour: '2-digit'} : {}, {minute: '2-digit',  second: '2-digit', timeZone: 'UTC'}));
        },
        play() {
            if (this.played) {
                this.player.pause();
            } else {
                this.player.play();
            }
            this.played = !this.played;
        },
    },
}