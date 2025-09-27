new Vue({
    el: '#app',

    vuetify: new Vuetify(),



    data: vm => ({
        date: (new Date(Date.now() - (new Date()).getTimezoneOffset() * 60000)).toISOString().substr(0, 10),
        dateFormatted: vm.formatDate((new Date(Date.now() - (new Date()).getTimezoneOffset() * 60000)).toISOString().substr(0, 10)),
        date1: new Date().toISOString().substr(0, 7),
        menu1: false,
        menu2: false,
        finishSprint: false,
        workSprint: false,
        queueSprint: false,
        addiction: false,
        numberValue: 7,
        detailTask: true,
        commentTask: false,
        tabHistory1:false,
        tabHistory2:false,
        tabHistory3:false,
        ierarhList: false,
        showFilter: false,
        typeComment: false,
        queueSprint1: false,
        workSprint1: false,
        showMore: false,
        switch1: false,
        switch2: false,
        switch3: true,
        repeatN: false,
        employment: false,
        dialog: true,
        swichBtn: false,

        workTab1: true,
        workTab2: false,

        breadcrumbs: [
            {
                text: 'Сделать дизайн',
                disabled: false,
                href: 'breadcrumbs_dashboard',
            },
            {
                text: 'Нарисовать иллюстрации для сайта',
                disabled: true,
                href: 'breadcrumbs_link_1',
            },
        ],

        breadcrumbsSprint: [
            {
                text: 'Сделать дизайн',
                disabled: false,
                href: 'breadcrumbs_dashboard',
            },
            {
                text: 'Sprint 12-2456',
                disabled: true,
                href: 'breadcrumbs_link_1',
            },
        ],

        itemSelect: ['1 неделя', '2 недели', '4 недели', 'Пользовательская'],
        notification: ['за 15 минут', 'за 30 минут', 'за 1 час'],
        day_week: ['Понедельник', 'Вторник', 'Среда', 'Четверг', 'Пятница', 'Суббота', 'Воскресенье'],


    //    calendar

        focus: '',
        type: 'month',
        typeToLabel: {
            month: 'Month',
            week: 'Week',
            day: 'Day',
        },
        selectedEvent: {},
        selectedElement: null,
        selectedOpen: false,
        events: [],
        colors: ['purple', 'tiffany', 'white'],
        names: ['Собрание', 'Обсуждение задачи', 'Согласовать правки', 'Отправить письмо Александру'],
        addCalendarEvent: false,
        showWorkListDay: false,
        addLocate: false,

        ready: false,
    }),



    computed: {
        computedDateFormatted () {
            return this.formatDate(this.date)
        },
        computedDateFormattedDatefns () {
            return this.date ? format(parseISO(this.date), 'EEEE, MMMM do yyyy') : ''
        },

        cal () {
            return this.ready ? this.$refs.calendar : null
        },
        nowY () {
            return this.cal ? this.cal.timeToY(this.cal.times.now) + 'px' : '-10px'
        },
    },

    watch: {
        date (val) {
            this.dateFormatted = this.formatDate(this.date)
        },
    },

    methods: {

        formatDate (date) {
            if (!date) return null

            const [year, month, day] = date.split('-')
            return `${month}/${day}/${year}`
        },
        parseDate (date) {
            if (!date) return null
            const [month, day, year] = date.split('/')
            return `${year}-${month.padStart(2, '0')}-${day.padStart(2, '0')}`
        },

    //    calendar


        getCurrentTime () {
            return this.cal ? this.cal.times.now.hour * 60 + this.cal.times.now.minute : 0
        },
        scrollToTime () {
            const time = this.getCurrentTime()
            const first = Math.max(0, time - (time % 30) - 30)

            this.cal.scrollToTime(first)
        },
        updateTime () {
            setInterval(() => this.cal.updateTimes(), 60 * 1000)
        },


        viewDay ({ date }) {
            this.focus = date
            this.type = 'day'
        },
        viewDayWork() {
            console.log('www')
            this.addCalendarEvent = false
            this.showWorkListDay = true
        },
        viewAddWork(e) {
            this.addCalendarEvent = true
            this.showWorkListDay = false
        },
        getEventColor (event) {
            return event.color
        },
        setToday () {
            this.focus = ''
        },
        prev () {
            this.$refs.calendar.prev()
        },
        next () {
            this.$refs.calendar.next()
        },
        showEvent ({ nativeEvent, event }) {
            const open = () => {
                this.selectedEvent = event
                this.selectedElement = nativeEvent.target
                requestAnimationFrame(() => requestAnimationFrame(() => this.selectedOpen = true))
            }

            if (this.selectedOpen) {
                this.selectedOpen = false
                requestAnimationFrame(() => requestAnimationFrame(() => open()))
            } else {
                open()
            }

            nativeEvent.stopPropagation()
        },
        updateRange ({ start, end }) {
            const events = []
            console.log(events);

            console.log(start);
            console.log(end);

            const min = new Date(`${start.date}T09:00:00`)
            const max = new Date(`${end.date}T18:59:59`)
            const days = (max.getTime() - min.getTime()) / 86400000
            const eventCount = this.rnd(days, days + 20)

            if(!this.events.length) {
                // for (let i = 0; i < eventCount; i++) {
                //     const allDay = this.rnd(0, 3) === 0
                //     const firstTimestamp = this.rnd(min.getTime(), max.getTime())
                //     const first = new Date(firstTimestamp - (firstTimestamp % 900000))
                //     const secondTimestamp = this.rnd(2, allDay ? 288 : 8) * 900000
                //     const second = new Date(first.getTime() + secondTimestamp);
                //     let big = false;
                //
                //     if(second - first != 1800000) big = true;
                //
                //     events.push({
                //         name: this.names[this.rnd(0, this.names.length - 1)],
                //         start: first,
                //         end: second,
                //         color: this.colors[this.rnd(0, this.colors.length - 1)],
                //         timed: !allDay,
                //         key: i,
                //         big: big,
                //     })
                //     console.log(second - first)
                // }



                events.push({
                    name: 'Обсуждение задач на новый релиз',
                    start: new Date(`2022-12-14T09:00:00`),
                    end: new Date(`2022-12-14T10:00:00`),
                    color: 'purple event_w50',
                    timed: true,
                    // key: i,
                    big: true,
                    exposed: true
                })
                events.push({
                    name: 'Отправить письмо Александру',
                    start: new Date(`2022-12-14T09:00:00`),
                    end: new Date(`2022-12-14T09:30:00`),
                    color: 'white event_w50',
                    timed: true,
                    // key: i,
                    big: false,
                    exposed: true,
                    checkbox: true
                })

                events.push({
                    name: 'Заказать воду',
                    start: new Date(`2022-12-14T09:30:00`),
                    end: new Date(`2022-12-14T10:00:00`),
                    color: 'white event_w50',
                    timed: true,
                    // key: i,
                    big: false,
                    exposed: true,
                    checkbox: true
                })

                events.push({
                    name: 'Заказать воду',
                    start: new Date(`2022-12-14T12:00:00`),
                    end: new Date(`2022-12-14T13:00:00`),
                    color: 'white',
                    timed: true,
                    // key: i,
                    big: false,
                    exposed: false,
                    checkbox: true
                })


                events.push({
                    name: 'Согласовать правки',
                    start: new Date(`2022-12-14T14:00:00`),
                    end: new Date(`2022-12-14T16:00:00`),
                    color: 'tiffany',
                    timed: true,
                    // key: i,
                    big: false,
                    exposed: false
                })


                events.push({
                    name: 'Собрание',
                    start: new Date(`2022-12-14T16:00:00`),
                    end: new Date(`2022-12-14T17:00:00`),
                    color: 'purple event_w50',
                    timed: true,
                    // key: i,
                    big: true,
                    exposed: true
                })

                events.push({
                    name: 'Собрание2',
                    start: new Date(`2022-12-14T16:00:00`),
                    end: new Date(`2022-12-14T18:00:00`),
                    color: 'purple event_w50',
                    timed: true,
                    // key: i,
                    big: true,
                    exposed: true
                })

                events.push({
                    name: 'Собрание',
                    start: new Date(`2022-12-14T18:00:00`),
                    end: new Date(`2022-12-14T19:00:00`),
                    color: 'purple event_w50',
                    timed: true,
                    // key: i,
                    big: true,
                    exposed: true
                })

                events.push({
                    name: 'Собрание',
                    start: new Date(`2022-12-14T18:00:00`),
                    end: new Date(`2022-12-14T18:30:00`),
                    color: 'purple event_w50',
                    timed: true,
                    // key: i,
                    big: false,
                    exposed: true
                })

                events.push({
                    name: 'Собрание',
                    start: new Date(`2022-12-14T18:30:00`),
                    end: new Date(`2022-12-14T19:00:00`),
                    color: 'purple event_w50',
                    timed: true,
                    // key: i,
                    big: false,
                    exposed: true
                })

                events.push({
                    name: 'Собрание',
                    start: new Date(`2022-12-15T09:00:00`),
                    end: new Date(`2022-12-15T09:30:00`),
                    color: 'white',
                    timed: true,
                    // key: i,
                    big: false,
                    exposed: true,
                    checkbox: true
                })

                events.push({
                    name: 'Согласовать правки',
                    start: new Date(`2022-12-15T10:00:00`),
                    end: new Date(`2022-12-15T11:00:00`),
                    color: 'tiffany',
                    timed: true,
                    // key: i,
                    big: false,
                    exposed: false
                })


                this.events = events


                console.log(this.$refs.calendar)
                console.log(this.$refs.calendar.days[0].day)
            }
        },
        rnd (a, b) {
            return Math.floor((b - a + 1) * Math.random()) + a
        },
    },


    mounted () {
        this.ready = true
        this.scrollToTime()
        this.updateTime()
    },
    // mounted () {
    //     this.$refs.calendar.checkChange()
    // },
})