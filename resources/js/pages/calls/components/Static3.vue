<template>
    <div>
        <div class="d-flex justify-center">
            <div class="d-flex rounded text-center align-center ma-3 white--text" stile="width: 343px; height: 68px; background-color: #525252;">
                <v-icon slot="prepend" class="pa-3" color="white">monitor_heart</v-icon>
                Обработан промежуточный этап, поставить в очередь
            </div>
            <div class="d-flex rounded text-center align-center ma-3 white--text" stile="width: 343px; height: 68px; background-color: #35B85A;">
                <v-icon slot="prepend" class="pa-3" color="white">check_circle</v-icon>
                Обработка обращения завершена успешно
            </div>
            <div class="d-flex rounded text-center align-center ma-3 pr-2 white--text" stile="width: 343px; height: 68px; background-color: #FF000096;">
                <v-icon slot="prepend" class="pa-3" color="white">error</v-icon>
                Не получилось помочь либо перестал отвечать
            </div>
        </div>
        <div class="d-flex justify-center pa-6">
            <v-icon slot="prepend" color="orange">error</v-icon>
            После завершения обработки клиенту перезвонит робот, чтобы оценить качество вашей работы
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