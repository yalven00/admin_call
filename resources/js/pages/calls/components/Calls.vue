<template>
    <div>
        <janus-sip :janus-url="['wss://112-24.ru:8989', '/janus']"/>

        <v-row class="pa-6" v-if="incomingCallsList[0]">
            <v-col md="3" class="d-flex justify-end align-center">
                <div>
                    <div class="d-flex justify-center" stile="font-size: 16px;">Клиент на линии</div>
                    <div class="d-flex justify-center" stile="font-size: 26px;">0:29</div>
                </div>
            </v-col>
            <v-col md="3" class="d-flex justify-start align-center">
                <v-btn @click="sipAnswer(incomingCalls[incomingCallsList[0]])" class="rounded-xl" :class="handset" width="388" height="74"><v-icon size="38">phone</v-icon> Принять звонок</v-btn>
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
                    v-model="callPhone" 
                    placeholder="79999999999" 
                    maxlength="11"
                    minlength="11"
                    :class="{'notvalid': failedValidation, 'valid': failedValidation===false}"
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
    </div>
</template>

<script>
import { mapGetters, mapState, mapActions } from 'vuex'
export default {
    data: () => ({
    }),
    mounted() {
    },
    components: {
        'janus-sip': require('@/components/janus/JanusSip.vue').default,
    },
    computed: {
        ...mapGetters('sip', {
            //callPhone: 'callPhone',
            failedValidation: 'failedValidation',
            incomingCallsList: 'incomingCallsList',
            incomingUsers: 'incomingUsers',
            incomingCalls: 'incomingCalls',
            handset: 'handset',
        }),
        callPhone: {
            get () {
                return this.$store.state.sip.callPhone
            },
            set (value) {
                this.$store.commit('sip/callPhone', value)
            }
        }
    },
    methods: {
        ...mapActions('sip', [
            'checkPhone',
        ]),
        ...mapActions('sip', [
            'sipDoCall',
        ]),
        ...mapActions('sip', [
            'sipAnswer',
        ]),
    },
}
</script>