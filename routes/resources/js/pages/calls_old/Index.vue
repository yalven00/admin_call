<template>
    <div>
        <v-row>
            <v-col md="2" class="d-flex justify-start align-center">
                <v-img src="/img/logo2.png" height="126px" width="126px" contain stile="border-radius: 10px;"></v-img>
                <v-icon size="65">mdi-headset</v-icon>
            </v-col>
            <v-col md="8" class="d-flex justify-center align-center">
                <div class="text-h2" v-if="sip.incomingCallsList[0]">Звонит: {{ sip.incomingUsers[sip.incomingCallsList[0]] ? sip.incomingUsers[sip.incomingCallsList[0]].name : sip.incomingCallsList[0] }}</div>
                <div class="text-h2" v-else>Линия свободна</div>
            </v-col>
            <v-col md="2" class="d-flex justify-end">
                <v-row>
                    <v-col md="12" class="d-flex justify-center align-end text-subtitle-1"><v-icon class="mr-3">mdi-account-circle-outline</v-icon> Иванов Иван</v-col>
                    <v-col md="6" class="d-flex justify-end align-start"><v-icon>mdi-headset</v-icon>120</v-col>
                    <v-col md="6" class="d-flex justify-start align-start"><v-icon>mdi-star-outline</v-icon>3,9</v-col>
                </v-row>
            </v-col>
        </v-row>
        <hr>
        <v-row class="pa-6" v-if="sip.incomingCallsList[0]">
            <v-col md="3" class="d-flex justify-end align-center">
                <div>
                    <div class="d-flex justify-center" stile="font-size: 16px;">Клиент на линии</div>
                    <div class="d-flex justify-center" stile="font-size: 26px;">0:29</div>
                </div>
            </v-col>
            <v-col md="3" class="d-flex justify-start align-center">
                <v-btn @click="sipAnswer(sip.incomingCalls[sip.incomingCallsList[0]])" class="rounded-xl" :class="handset" width="388" height="74"><v-icon size="38">phone</v-icon> Принять звонок</v-btn>
            </v-col>
            <v-col md="3" class="d-flex justify-end align-center" v-if="handset == 'red'">
                <div>
                    <div stile="font-size: 14px; padding-left: 33px;">ФИО, должность</div>
                    <v-select
                        menu-props="auto"
                        label="Select"
                        prepend-icon="mdi-account-circle-outline"
                        dense
                        outlined
                    ></v-select>
                </div>
            </v-col>
            <v-col md="3" class="d-flex justify-start align-center" v-if="handset == 'red'">
                <v-btn color="#E7873B" height="36" width="154" class="rounded white--text">Переадресовать</v-btn>
            </v-col>
        </v-row>

        <v-row class="pa-6" v-else>
            <v-col md="3" class="d-flex justify-end align-center">
                <v-text-field
                    v-model="callPhone" placeholder="79999999999" 
                    maxlength="11"
                    minlength="11"
                    :class="{'notvalid': failedValidation.phone, 'valid': failedValidation.phone===false}"
                    @input="checkPhone"
                ></v-text-field>
            </v-col>
            <v-col md="3" class="d-flex justify-start align-center">
                <v-btn :disabled="!handset" @click="sipDoCall" class="rounded-xl" :class="handset" width="388" height="74"><v-icon size="38">phone</v-icon> Позвонить клиенту</v-btn>
            </v-col>
            <v-col md="3" class="d-flex justify-end align-center" v-if="handset == 'red'">
                <div>
                    <div stile="font-size: 14px; padding-left: 33px;">ФИО, должность</div>
                    <v-select
                        menu-props="auto"
                        label="Select"
                        prepend-icon="mdi-account-circle-outline"
                        dense
                        outlined
                    ></v-select>
                </div>
            </v-col>
            <v-col md="3" class="d-flex justify-start align-center" v-if="handset == 'red'">
                <v-btn color="#E7873B" height="36" width="154" class="rounded white--text">Переадресовать</v-btn>
            </v-col>
        </v-row>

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
        <v-row class="pa-6">
            <v-col md="9">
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
            </v-col>
            <v-col md="3">
                <a class="d-flex" href="#">добавить чат с клиентом</a>
                <a class="d-flex" href="#">добавить чат с партнёром</a>
                <div class="h4 py-6">Чат с коллегами по обращению #4534</div>
                <v-sheet
                    border
                    height="auto"
                    min-height="100"
                    outlined
                    width="100%"
                >
                    <v-tabs v-model="chat">
                        <v-tab v-for="publicRoom in textroom.publicRooms" :key="publicRoom" style="width: 50%;">{{ publicRoom }}</v-tab>
                    </v-tabs>
                    <v-tabs-items v-model="chat" class="pt-6">
                        <!--<v-tab-item>
                            <v-list style="height: 726px" class="overflow-y-auto">
                                <v-list-item style="width: 78.5%;">
                                    <v-list-item-content>
                                        <v-list-item-title>Петр Васильевич, гл продажник</v-list-item-title>
                                        <v-list-item-subtitle style="white-space: normal; border: 1px solid;" class="rounded pa-2 grey--text">
                                            Привет, я помню этого чела, он странный.
                                        </v-list-item-subtitle>
                                    </v-list-item-content>
                                </v-list-item>
                                <v-list-item style="width: 78.5%; margin-left: 21.5%">
                                    <v-list-item-content>
                                        <v-list-item-title class="d-flex justify-end">Вы</v-list-item-title>
                                        <v-list-item-subtitle style="white-space: normal; border: 1px solid;" class="rounded pa-2 grey--text">
                                            Да, попросил на все шины шиномонтаж. Что делать?
                                        </v-list-item-subtitle>
                                    </v-list-item-content>
                                </v-list-item>
                                <v-list-item style="width: 78.5%;">
                                    <v-list-item-content>
                                        <v-list-item-title>Петр Васильевич, гл продажник</v-list-item-title>
                                        <v-list-item-subtitle style="white-space: normal; border: 1px solid;" class="rounded pa-2 grey--text">
                                            Говори, что не можем, мол, это партнёр решает, пусть попробует позвонить ему, номер есть у него в пдф
                                        </v-list-item-subtitle>
                                    </v-list-item-content>
                                </v-list-item>
                                <v-list-item style="width: 78.5%; margin-left: 21.5%">
                                    <v-list-item-content>
                                        <v-list-item-title class="d-flex justify-end">Вы</v-list-item-title>
                                        <v-list-item-subtitle style="white-space: normal; border: 1px solid;" class="rounded pa-2 grey--text">
                                            Понял, спасибо.
                                        </v-list-item-subtitle>
                                    </v-list-item-content>
                                </v-list-item>
                                <v-list-item style="width: 78.5%;">
                                    <v-list-item-content>
                                        <v-list-item-title>Петр Васильевич, гл продажник</v-list-item-title>
                                        <v-list-item-subtitle style="white-space: normal; border: 1px solid;" class="rounded pa-2 grey--text">
                                            Мне звонил сейчас чел с точки на маркса, сказал, что какой-то странный клиент просил шиномонтаж бесплатно на все шины, ессно на точке ему отказали. бывает.
                                        </v-list-item-subtitle>
                                    </v-list-item-content>
                                </v-list-item>
                            </v-list>
                            <hr>
                            <v-text-field>
                                <v-icon slot="prepend">attach_file</v-icon>
                                <v-icon slot="append" class="mx-2">cloud</v-icon>
                                <v-icon slot="append" class="mx-2">videocam</v-icon>
                                <v-icon slot="append" class="mx-2">send</v-icon>
                            </v-text-field>
                        </v-tab-item>-->
                        <v-tab-item v-for="publicRoom in textroom.publicRooms" :key="publicRoom">
                            <!--event: {{ textroom.event }}-->
                            <chat-list :room-name="publicRoom" :username="textroom.username" :event="textroom.event" :msgs="textroom.rooms[publicRoom].messages" v-if="textroom.rooms[publicRoom]"></chat-list>
                            <!--<v-list style="height: 726px" class="overflow-y-auto" v-if="textroom.rooms[publicRoom]">
                                <v-list-item :style="msg.from == textroom.username ? 'width: 78.5%; margin-left: 21.5%;' : 'width: 78.5%;'" v-for="( msg, km ) in textroom.rooms[publicRoom].messages" :key="km">
                                    <v-list-item-content>
                                        <v-list-item-title :class="msg.from == textroom.username ? 'd-flex justify-end' : ''">[{{ msg.datetime }}]&nbsp;<b v-html="msg.from == textroom.username ? 'Вы' : msg.from" :style="'color:' + msg.color"></b></v-list-item-title>
                                        <v-list-item-subtitle v-if="msg.message" style="white-space: normal; border: 1px solid;" class="rounded pa-2 grey--text" v-html="msg.message"></v-list-item-subtitle>
                                    </v-list-item-content>
                                </v-list-item>
                            </v-list>-->
                            <hr>
                            <v-text-field v-model="textroom.participantsDatasend[publicRoom]" v-on:keyup.enter="trSendMsg(publicRoom)">
                                <v-icon slot="prepend">attach_file</v-icon>
                                <v-icon slot="append" class="mx-2">cloud</v-icon>
                                <v-icon slot="append" class="mx-2">videocam</v-icon>
                                <v-icon slot="append" class="mx-2">send</v-icon>
                            </v-text-field>
                        </v-tab-item>
                    </v-tabs-items>
                </v-sheet>
            </v-col>
        </v-row>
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
    import Sip from './Sip.js';
    import Textroom from './Textroom.js';
    import { Janus } from 'janus-gateway';
    const JANUS_URL = [
        "wss://112-24.ru:8989",
        "/janus"
    ];
    export default {
        components: {
            'chat-list': require('./components/ChatList.vue').default,
        },
        mixins: [Sip, Textroom],
        mounted() {
            this.calls.items.push(Object.assign({}, this.calls.items[0], {id: 342235}));
            this.calls.items.push(Object.assign({}, this.calls.items[0], {id: 342236}));

            this.call.order.items.push(this.call.order.items[0]);
            this.call.order.items.push(this.call.order.items[0]);
            
            Janus.init({
                debug: "all",
                dependencies: Janus.useDefaultDependencies(),
                callback: () => {
                    this.connect(JANUS_URL)
                }
            })
        },
        methods: {
            connect(server) {
                this.janus = new Janus({
                    server,
                    success: () => {
                        this.sipAttachPlugin()
                        this.trAttachPlugin()
                    },
                    error: (error) => {
                        this.onError('Failed to connect to janus server', error)
                    },
                    destroyed: () => {
                        window.location.reload()
                    }
                })
            },
            onError(message, error='') {
                Janus.error(message, error)
                this.error = message + error
            },
            onStatus(message, error='') {
                this.status = message + error
            },
            escapeXmlTags(value) {
                if (value) {
                    var escapedValue = value.replace(new RegExp('<', 'g'), '&lt');
                    escapedValue = escapedValue.replace(new RegExp('>', 'g'), '&gt');
                    return escapedValue;
                }
            },
            getDateString(jsonDate) {
                var when = new Date();
                if(jsonDate) {
                    when = new Date(Date.parse(jsonDate));
                }
                var dateString =
                        ("0" + when.getUTCHours()).slice(-2) + ":" +
                        ("0" + when.getUTCMinutes()).slice(-2) + ":" +
                        ("0" + when.getUTCSeconds()).slice(-2);
                return dateString;
            },
        },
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