<template>
    <div>
        <v-row class="pa-6">
            <v-col md="6">
                <div class="text-h6">О клиенте</div>
                <v-row class="pt-6" stile="font-size: 20px;">
                    <v-col md="4">Смирнов Иван Иванович</v-col>
                    <v-col md="4"><a href="#">ivan.ivanovich@smirnov.ru</a></v-col>
                    <v-col md="4"><a href="#">+7 920 001 01 01</a></v-col>
                </v-row>
            </v-col>
            <v-col md="1">
               
            </v-col>
            <v-col md="5">
                <div class="text-h6">Ссылки</div>
                <v-row class="pt-6" stile="font-size: 20px;">
                    <v-col md="4"><a href="#">Подбор товаров</a></v-col>
                    <v-col md="8"><a href="#">Проверить время перед записью на услугу</a></v-col>
                </v-row>
            </v-col>
        </v-row>

        <div class="pa-6">
            <v-tabs v-model="tab">
                <v-tab stile="text-transform: none; font-size: 24px;">Активные обращения</v-tab>
                <v-tab stile="text-transform: none; font-size: 24px;">Архив обращений</v-tab>
                <v-tab stile="text-transform: none; font-size: 24px; max-width: none;"><v-icon>add_box</v-icon> Создать новое обращение</v-tab>
            </v-tabs>
            <v-tabs-items v-model="tab" class="pt-6">
                <v-tab-item>
                    <v-data-table
                        :headers="calls.headers"
                        :items="calls.items"
                        :items-per-page="5"
                        class="elevation-1"
                        hide-default-header
                    >
                        <template #header="{ props: { headers } }">
                            <thead class="v-data-table-header" stile="background: #EAEAEA;">
                                <tr>
                                    <th
                                    v-for="header in headers"
                                    :key="header.value"
                                    scope="col"
                                    >
                                    {{ header.text }}
                                    </th>
                                </tr>
                            </thead>
                        </template>
                    </v-data-table>
                </v-tab-item>
                <v-tab-item>
                    <v-data-table
                        :headers="calls.headers"
                        :items="calls.items"
                        :items-per-page="5"
                        class="elevation-1"
                        hide-default-header
                    >
                        <template #header="{ props: { headers } }">
                            <thead class="v-data-table-header" stile="background: #EAEAEA;">
                                <tr>
                                    <th
                                    v-for="header in headers"
                                    :key="header.value"
                                    scope="col"
                                    >
                                    {{ header.text }}
                                    </th>
                                </tr>
                            </thead>
                        </template>
                    </v-data-table>
                </v-tab-item>
                <v-tab-item>
                    
                </v-tab-item>
            </v-tabs-items>
        </div>
        <div class="text-h5 pa-6">Вы выбрали обращение к заказу № 342234 от 11.12.21г</div>
        <v-row class="pa-6">
            <v-col md="2">
                Дата обращения<br>
                <b>12.12.21г</b>
            </v-col>
            <v-col md="3">
                Тип оплаты<br>
                <b>Оплата наличными или банковской картой</b>
            </v-col>
            <v-col md="2">
                Источник<br>
                <b>Новый сайт</b>
            </v-col>
            <v-col md="2">
                Ответственный<br>
                <v-icon class="mr-3">mdi-account-circle-outline</v-icon><b>Иванов Иван</b>
            </v-col>
            <v-col md="3">
                Длительность выполнения<br>
                <b>1 день 15 часов 34 минуты</b>
            </v-col>
        </v-row>
        <div class="pa-6">
            <div class="h6">Товары</div>
            <v-data-table
                :headers="call.order.headers"
                :items="call.order.items"
                :items-per-page="5"
                class="elevation-1"
            ></v-data-table>
        </div>
        <div class="pa-6">
            <div class="text-h6">Комментарий к заказу</div>
            <div class="pa-6">А можно все колёса поставить бесплатно?! Как постоянному кленту. Заказа с сайта Нокиан. </div>
        </div>
        <div class="pa-6">
            <div class="h6">Услуги</div>
            <v-data-table
                :headers="call.services.headers"
                :items="call.services.items"
                :items-per-page="5"
                class="elevation-1"
            ></v-data-table>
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