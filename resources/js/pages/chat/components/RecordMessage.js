export default {
    
    data: () => ({
        player: null,
        recording: false,
        fullscreen: false,
        intervalTimer: null,
        currentTime: '00:00',
    }),
    created() {
        this.ref = 'record-' + this._uid;
    },
    methods: {
        stop() {
            this.player.srcObject.getTracks().forEach(track => track.stop());
            this.recording = false;
            setTimeout(() => {clearInterval(this.intervalTimer);}, 1000);
        },
        record() {
            let that = this;
            this.player = this.$refs[this.ref];
            this.player.muted = true;
            navigator.mediaDevices.getUserMedia({
                    video: !this.onlyAudio,
                    audio: true
                }).then(stream => {
                    this.player.srcObject = stream;
                    this.player.captureStream = this.player.captureStream || this.player.mozCaptureStream;
                    return new Promise(resolve => that.player.onplaying = resolve);
                }).then(() => 
                    this.startRecording(that.player.captureStream())
                ).then(recordedChunks => {
                    let metadata = {
                        type: (this.onlyAudio ? "audio/ogg" : "video/webm")
                    };
                    let recordedBlob = new Blob(recordedChunks, metadata);
                    //let recordURL = URL.createObjectURL(recordedBlob);
                    let file = new File([recordedBlob], 'record.' + (this.onlyAudio ? "ogg" : "webm"), metadata);
                    this.$emit('onRecordMessage', file);
                    //window.open(recordURL, '_blank');
                    /*console.log("Successfully recorded " + recordedBlob.size + " bytes of " +
                        recordedBlob.type + " media.");*/
                })
                .catch(console.log);
            this.recording = true;
            this.intervalTimer = setInterval(() => {
                this.currentTime = this.timeFormat(this.player.currentTime)
            }, 1000);
        },
        startRecording(stream) {
            let that = this;
            let recorder = new MediaRecorder(stream);
            let data = [];

            recorder.ondataavailable = event => data.push(event.data);
            recorder.start();

            let stopped = new Promise((resolve, reject) => {
                recorder.onstop = resolve;
                recorder.onerror = event => reject(event.name);
            });

            let recorded = (new Promise(resolve => setTimeout(resolve, 500))).then(
                () => !that.recording && recorder.state == "recording" && recorder.stop()
            );

            return Promise.all([stopped, recorded]).then(() => data);
        },
        timeFormat(seconds) {
            return (new Date(Math.ceil(seconds) * 1000)).toLocaleTimeString('ru', Object.assign(seconds >= 60 * 60 ? {hour: '2-digit'} : {}, {minute: '2-digit',  second: '2-digit', timeZone: 'UTC'}));
        },
    },
};