<template>
    <div>
        <div class="text-h6">История обработки обращения</div>
        <v-row class="py-6">
            <v-col md="6">
                <b class="h7 d-flex">Кратко суть и статус обработки заявки</b>
                <div class="d-flex">
                    <v-icon slot="prepend" class="mr-2">edit</v-icon>
                    Говорит, что приехал на карла маркса сегодня, но ему сказали, что шин нет. Говорит, что на сайте в лс стоит статус: доставлено у шин. Позвонить на точку, уточнить.
                </div>
            </v-col>
            <v-col md="6">
                <b class="h7 d-flex">Напоминание</b>
                <div class="d-flex">
                    <v-icon slot="prepend" class="mr-2">notifications_active</v-icon>
                    до 12.12.21 Перезвонить сначала на точку, узнать почему не было шин, когда приехал покупатель! Потом перезвонить клиенту.
                </div>
            </v-col>
        </v-row>

        <div class="pt-9">
            <div class="pt-3">
                <div class="d-flex flex-row">
                    <b class="h5 mr-2">Комментарий</b>
                    <div>15:00 23 сент 2021г</div>
                </div>
                <v-row class="pa-6">
                    <v-col md="10">
                        Говори, что не может, мол, это партнёр решает, пусть попробует позвонить ему, номер есть в него в пдф. Говори, что не может, мол, это партнёр решает, пусть попробует позвонить ему, номер есть в него в пдф
                    </v-col>
                    <v-col md="2" class="d-flex align-end">
                        <v-icon slot="prepend">mdi-account-circle-outline</v-icon>
                        Иванов Иван
                    </v-col>
                </v-row>
                <hr>
            </div>

            <div class="pt-3">
                <div class="d-flex flex-row">
                    <b class="h5 mr-2">Ответ по почте</b>
                    <div>15:00 23 сент 2021г</div>
                </div>
                <v-row class="pa-6">
                    <v-col md="10">
                        Спасибо!
                    </v-col>
                    <v-col md="2" class="d-flex align-end">
                        Клиент
                    </v-col>
                </v-row>
                <hr>
            </div>

            <div class="pt-3">
                <div class="d-flex flex-row">
                    <b class="h5 mr-2">Изменение заказа</b>
                    <div>15:00 23 сент 2021г</div>
                </div>
                <v-row class="pa-6">
                    <v-col md="10">
                        <a>Шины Cordiant Comfort 2 175/70 R13 86H</a> -> <a>Шины Cordiant Comfort 2 185/70 R13 86H</a>
                    </v-col>
                    <v-col md="2" class="d-flex align-end">
                        <v-icon slot="prepend">mdi-account-circle-outline</v-icon>
                        Иванов Иван
                    </v-col>
                </v-row>
                <hr>
            </div>

            <div class="pt-3">
                <div class="d-flex flex-row">
                    <b class="h5 mr-2">Изменение статуса</b>
                    <div>15:00 23 сент 2021г</div>
                </div>
                <v-row class="pa-6">
                    <v-col md="10">
                        <a>Шины Cordiant Comfort 2 175/70 R13 86H</a>  Новый ->  В пути
                    </v-col>
                    <v-col md="2" class="d-flex align-end">
                        <v-icon slot="prepend">mdi-account-circle-outline</v-icon>
                        Иванов Иван
                    </v-col>
                </v-row>
                <hr>
            </div>
        </div>

        <div class="pt-12">
            <b class="h5 mr-2">Добавить</b>
            <v-tabs v-model="history">
                <v-tab>Комментарий</v-tab>
                <v-tab>Письмо</v-tab>
                <v-tab>СМС</v-tab>
                <v-tab>Звонок</v-tab>
                <v-tab>Напоминание</v-tab>
                <v-tab>Задачу</v-tab>
            </v-tabs>
            <v-row class="pa-6">
                <v-col md="7" class="d-flex align-end">
                    <v-textarea
                        label=""
                        value=""
                    ></v-textarea>
                </v-col>
                <v-col md="2" class="d-flex align-end">
                    <v-btn color="orange" class="mb-5">Отправить</v-btn>
                </v-col>
            </v-row>
        </div>
    </div>
</template>

<script>
    export default {
        data: () => ({
            janus: null,
            error: null,
            status: null,
              
            tab: null,
            chat: null,
            history: null,
            calls: {
                headers: [
                    { text: '№', value: 'id' },
                    { text: 'Дата', value: 'date' },
                    { text: 'Тип', value: 'type' },
                    { text: 'Кратко суть', value: 'short_desc' },
                    { text: 'Напоминание', value: 'notify' },
                    { text: 'Последние звонки', value: 'last_calls' },
                    { text: 'Ответственный', value: 'operator' },
                    { text: 'Длительность выполнения', value: 'created_at' },
                    { text: 'Статус', value: 'status' },
                ],
                items: [
                    {
                        id: 342234,
                        date: '12.12.2021',
                        type: 'Помощь',
                        short_desc: 'Говорит, что приехал на карла маркса сегодня, но ему сказали, что шин нет. Говорит, что на сайте в лс стоит статус: доставлено у шин. Позвонить на точку, уточнить.',
                        notify: '12.12.2021 14:54',
                        last_calls: [],
                        operator: 'Иванов Иван',
                        created_at: '1 дн 15 ч 34 мин',
                        status: 'Ожидание',
                    },
                ],
            },
            call: {
                order: {
                    headers: [
                        { text: 'Наименование товара', value: 'name' },
                        { text: 'Цена за штуку', value: 'price' },
                        { text: 'Количество', value: 'amount' },
                        { text: 'Общая цена', value: 'summ' },
                        { text: 'Акции', value: 'actions' },
                        { text: 'Пункт выдачи', value: 'point' },
                        { text: 'Тип доставки', value: 'order_type' },
                        { text: 'Дата доставки', value: 'delivery_date' },
                        { text: 'Статус', value: 'status' },
                    ],
                    items: [
                        {
                            name: 'Шины Cordiant Comfort 2 175/70 R13 86H',
                            price: '2 552',
                            amount: '6',
                            summ: '15 312',
                            actions: 'Скидки всем!',
                            point: 'Нижний Новгород, Карла Маркса, 60в',
                            order_type: 'Самовывоз',
                            delivery_date: '20 сент 2021г',
                            status: 'Доставлен',
                        },
                    ],
                },
                services:{
                    headers: [
                        { text: 'Наименование услуги', value: 'name' },
                        { text: 'Специфич данные', value: 'desc' },
                        { text: 'Дата и время', value: 'datetime' },
                        { text: 'Марка авто', value: 'mark' },
                        { text: 'Модель авто', value: 'model' },
                        { text: 'Гос. номер', value: 'gosnum' },
                        { text: 'Пункт оказания услуги, точка', value: 'point' },
                        { text: 'Комментарий', value: 'comment' },
                        { text: 'Статус', value: 'status' },
                    ],
                    items: [
                        {
                            name: 'Сезонное хранение шин и дисков',
                            desc: '№ поклажи 322342',
                            datetime: '15:00 23 сент 21г',
                            mark: 'УАЗ',
                            model: 'Патриот',
                            gosnum: 'О 111 ОО 52',
                            point: 'Нижний Новгород, Карла Маркса, 60в',
                            comment: 'хочу забрать на этой неделе. реально?',
                            status: 'Новый',
                        },
                    ],
                },
            },
        }),
    }
</script>