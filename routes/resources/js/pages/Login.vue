<template>
    <!--https://ru.vuejs.org/v2/cookbook/form-validation.html-->

    <form class="form-user" @submit="$helpers.noSubmit" ref="form">
        <div class="form-user__title">
            <div class="form-user__link-return" v-if="step" @click="walk(false)"> <i class="icon-angle-down link-return__icon"></i>Назад</div>
            <h2>{{ stepTitle }}</h2>
            <div class="form-user__descrition" v-if="description" v-html="description"></div>
            <span class="input-error-text" v-if="error" v-html="error"></span>
        </div>
        <div class="form-user__content" v-for="(fData, fAct) in form" :key="fAct" v-if="action == fAct">
            <template v-for="(stepData, fStep) in fData" v-if="step == fStep">
                <template v-for="field in stepData.fields">
                    <div class="text_online__bold">
                        {{ field.label }}
                    </div>
                    <div class="form-input-area" v-if="field.type == 'file'">
                        <input :type="field.type ? (field.view ? 'text' : field.type) : 'text'" :ref="field.model" @change="changeFile" v-show="false" />
                        <div class="area-input-photo" v-if="!data[field.model]" @dragover="dndFile" @drop="dndFile" @click="$refs[field.model][0].click()">Нажмите для выбора, или перетащите файл прямо сюда</div>
                        <div class="area-input-photo__info" v-else>
                            <div class="chat_cart__avatar">
                                <div class="chat_cart__avatar__img" :style="{'background-image': `url('${data[field.model][0].src}')`}"></div>
                            </div>
                            <button class="btn__blue-border btn__blue-inline edit-photo-user" @click="$refs[field.model][0].click()">Изменить</button>
                            <button class="btn-border" @click="deleteFile">Удалить</button>
                        </div>
                    </div>
                    <div class="form-input-area" v-else>
                        <input :type="field.type ? (field.view ? 'text' : field.type) : 'text'" class="inpt" :class="{'input-error': errors && errors[field.model]}" v-model="data[field.model]" :name="field.model" placeholder="" required />
                        <span v-if="field.view != undefined" class="show-password" :class="{view: field.view}" @click="field.view = !field.view"><i class="icon-eye"></i></span>
                        <span class="input-error-text" v-if="errors && errors[field.model]">{{ errors[field.model] }}</span>
                    </div>
                </template>
                <div class="btn-row-form">
                    <a class="btn btn__blue-text form-user__fogot-password" @click="action = 'forgot'; step = 0;" v-if="action == 'auth'">Не помню пароль</a>
                    <a class="btn btn__blue-text" @click="action = 'auth'; step = 0;" v-if="action == 'registration' || action == 'forgot'">Авторизоваться</a>
                    <a class="btn btn__blue-text" @click="action = 'registration'; step = 0;" v-if="action == 'forgot' || action == 'auth'">Регистрация</a>
                </div>
                <button class="btn btn__blue submit" v-if="step < (fData.length - 1)" block @click="walk()">Далее</button>
                <button type="submit" class="btn btn__blue submit" v-if="action == 'auth' && step == (fData.length - 1)" block @click="walk()">Войти</button>
                <button type="submit" class="btn btn__blue submit" v-if="action == 'registration' && step == (fData.length - 1)" block @click="walk()">Регистрация</button>
                <button type="submit" class="btn btn__blue submit" v-if="action == 'forgot' && step == (fData.length - 1)" block @click="walk()">Готово</button>
            </template>
        </div>
        <div class="check-code" v-if="loadSpinner && false"><i class="icon-spinner-alt"></i></div>
    </form>
</template>

<script>
    import Validatable from '@/mixins/Validatable.js';

    export default {
        data() {
            return {
                valid: false,
                auth_error: false,
                sendingRequest: false,
                error: null,
                errors: null,

                data: {
                    email: null,
                    password: null,

                    code: null,
                    repassword: null,

                    file: null,
                    first_name: null,
                    last_name: null,
                },

                user: null,

                checkCode: {},

                passwordView: false,
                repasswordView: false,

                step: 0,
                action: 'auth', //registration, forgot

                form: {
                    auth: [
                        {
                            title: 'Авторизация',
                            fields: [
                                {
                                    label: 'E-mail',
                                    type: 'email',
                                    model: 'email',
                                },
                                ],
                        },
                        {
                            title: 'Авторизация',
                            fields: [
                                {
                                    label: 'Пароль',
                                    type: 'password',
                                    model: 'password',
                                    view: false,
                                },
                            ],
                        },
                    ],
                    registration: [
                        {
                            title: 'Регистрация',
                            fields: [
                                {
                                    label: 'E-mail',
                                    type: 'email',
                                    model: 'email',
                                },
                                ],
                        },
                        {
                            title: 'Регистрация',
                            fields: [
                                {
                                    label: 'Код из письма',
                                    model: 'code',
                                },
                                ],
                        },
                        {
                            title: 'Придумайте пароль',
                            fields: [
                                {
                                    label: 'Пароль',
                                    type: 'password',
                                    model: 'password',
                                    view: false,
                                },
                                {
                                    label: 'Повторите пароль',
                                    type: 'password',
                                    model: 'repassword',
                                    view: false,
                                },
                            ],
                        },
                        {
                            title: 'Введите личные данные',
                            fields: [
                                {
                                    label: 'Фото',
                                    type: 'file',
                                    model: 'file',
                                },
                                {
                                    label: 'Имя',
                                    model: 'first_name',
                                },
                                {
                                    label: 'Фамилия',
                                    model: 'last_name',
                                },
                            ],
                        },
                    ],
                    forgot: [
                    {
                            title: 'Восстановление пароля',
                            fields: [
                                {
                                    label: 'E-mail',
                                    type: 'email',
                                    model: 'email',
                                },
                                ],
                        },
                        {
                            title: 'Восстановление пароля',
                            fields: [
                                {
                                    label: 'Код из письма',
                                    model: 'code',
                                },
                                ],
                        },
                        {
                            title: 'Придумайте пароль',
                            fields: [
                                {
                                    label: 'Новый пароль',
                                    type: 'password',
                                    model: 'password',
                                    view: false,
                                },
                                {
                                    label: 'Повторите пароль',
                                    type: 'password',
                                    model: 'repassword',
                                    view: false,
                                },
                            ],
                        },
                    ],
                },

                title: null,
                description: null,

                loadSpinner: false,
            }
        },
        mixins: [Validatable],
        computed: {
            stepTitle() {
                return this.title ? this.title : (this.form[this.action][this.step] ? this.form[this.action][this.step].title : this.form[this.action][this.step - 1].title);
            }
        },
        mounted() {
            let cookieUser = this.$helpers.getCookie('user');
            if (cookieUser) {
                this.user = JSON.parse(cookieUser);
                if (!!this.user.email) {
                    this.data.email = this.user.email;
                    this.title = `Здравствуйте, ${this.user.first_name}!`;
                    this.step = 1;
                }
            }
        },
        methods: {
            validEmail: function (email) {
                var re = /^(([^<>()[\]\\.,;:\s@"]+(\.[^<>()[\]\\.,;:\s@"]+)*)|(".+"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{1,}))$/;
                return email == 'admin' || re.test(email);
            },
            checkErrors(data) {
                if (data?.errors) {
                    this.errors = {};
                    for (var field in data.data.errors) {
                        this.$set(this.errors, field, data.data.errors[field].join('<br>'));
                    }
                }
            },
            walk(forward = true) {
                if (forward) {
                    this.step++;
                } else {
                    this.step--;
                }
                this.title = null;
                this.description = null;
                this.error = null;
                this.errors = null;
            },
            login() {
                let loginOptions =  {
                    params: {
                        email: this.data.email,
                        password: this.data.password
                    },
                    redirect: {name: 'chat'},
                    fetchUser: true
                };
                this.sendingRequest = true;
                this.loadSpinner = true;
                return this.$auth.login(loginOptions).then(r => {
                    this.$helpers.setCookie('user', JSON.stringify({
                        id: r.data?.id,
                        first_name: r.data?.first_name,
                        email: r.data?.email,
                        number: r.data?.number,
                    }), {'max-age': 2592000});
                });
            },
            dndFile(e) {
                e.preventDefault();
                if (e.type == 'drop') {
                    console.log(this.$refs);
                    this.$refs.file[0].files = e.dataTransfer.files;
                    this.$refs.file[0].dispatchEvent(new Event('change'));
                }
            },
            changeFile() {
                let file = this.$refs.file[0].files;
                file[0].src = URL.createObjectURL(file[0]);
                this.$set(this.data, 'file', file);
            },
            deleteFile() {
                this.data.file = this.$refs.file[0].value = null;
            },
        },
        watch: {
            step() {
                switch (this.action) {
                    case 'auth':
                        switch (this.step) {
                            case 1:
                                if (!this.data.email || !this.validEmail(this.data.email)) {
                                    this.step--
                                }
                            break;
                            case 2:
                                this.login().catch(() => {
                                    this.auth_error = true;
                                    this.error = 'Неверно введен логин или пароль';
                                })
                                .finally(() => {
                                    this.loadSpinner = false;
                                    this.sendingRequest = false;
                                    sessionStorage.clear();
                                })
                                this.step--
                            break;
                        }
                    break;
                    case 'registration':
                        switch (this.step) {
                            case 1:
                                if (!this.data.email || !this.validEmail(this.data.email)) {
                                    this.step--
                                } else if (!!this.checkCode[this.data.email]) {
                                    //this.step++;
                                } else {
                                    this.loadSpinner = true;
                                    this.$api.user.register({email: this.data.email}).then((r) => {
                                        if (r.data?.sucess) {
                                            this.description = r.data.sucess_text;
                                            /*this.loadSpinner = true;
                                            this.$api.user.sendCode({email: this.data.email}).then((r) => {
                                                if (r.data?.sucess) {
                                                    this.description = r.data.sucess_text;
                                                } else {
                                                    this.step--;
                                                    this.error = 'Ошибка отправки кода';
                                                }
                                                this.checkErrors(r.data);
                                            }).catch((e) => {
                                                this.step--;
                                                this.error = 'Ошибка отправки кода';
                                                this.checkErrors(e.response.data);
                                            }).finally(() => {
                                                this.loadSpinner = false;
                                            });*/
                                        } else {
                                            this.step--;
                                            this.error = 'Ошибка регистрации';
                                        }
                                        this.checkErrors(r.data);
                                    }).catch((e) => {
                                        this.step--;
                                        this.error = 'Ошибка регистрации';
                                        this.checkErrors(e.response.data);
                                    })
                                    .finally(() => {
                                        this.loadSpinner = false;
                                    });
                                    /*this.$api.user.sendCode({email: this.data.email}).then((r) => {
                                        if (r.data?.sucess) {
                                            this.description = r.data.sucess_text;
                                        } else {
                                            this.step--;
                                            this.error = 'Ошибка отправки кода';
                                        }
                                        this.checkErrors(r.data);
                                    }).catch((e) => {
                                        this.step--;
                                        this.error = 'Ошибка отправки кода';
                                        this.checkErrors(e.response.data);
                                    }).finally(() => {
                                        this.loadSpinner = false;
                                    });*/
                                }
                            break;
                            case 2:
                                if (!this.data.code) {
                                    this.step--
                                } else {
                                    this.loadSpinner = true;
                                    this.$api.user.checkCode({
                                        email: this.data.email,
                                        code: this.data.code,
                                    }).then((r) => {
                                        if (!r.data?.sucess) {
                                            this.step--;
                                            this.error = 'Ошибка кода';
                                        } else {
                                            this.checkCode[this.data.email] = true;
                                        }
                                        this.checkErrors(r.data);
                                    }).catch((e) => {
                                        this.step--;
                                        this.error = 'Ошибка кода';
                                        this.checkErrors(e.response.data);
                                    }).finally(() => {
                                        this.loadSpinner = false;
                                    });
                                }
                            break;
                            case 3:
                                if (!this.data.password || this.data.password != this.data.repassword) {
                                    this.step--
                                }
                            break;
                            case 4:
                                if (!this.data.first_name || !this.data.last_name) {
                                    this.step--
                                } else {
                                    this.loadSpinner = true;
                                    this.$api.user.register(
                                        Object.assign({
                                            email: this.data.email,
                                            code: this.data.code,
                                            password: this.data.password,
                                            first_name: this.data.first_name,
                                            last_name: this.data.last_name,
                                        }, this.data.file ? {file: this.data.file[0]} : {})
                                    ).then((r) => {
                                        if (r.data?.sucess) {
                                            this.login().finally(() => {
                                                this.loadSpinner = false;
                                                this.sendingRequest = false;
                                                sessionStorage.clear();
                                            });
                                        } else {
                                            this.step--;
                                            this.error = 'Ошибка регистрации';
                                        }
                                        this.checkErrors(r.data);
                                    }).catch((e) => {
                                        this.step--;
                                        this.error = 'Ошибка регистрации';
                                        this.checkErrors(e.response.data);
                                    })
                                    .finally(() => {
                                        this.loadSpinner = false;
                                    });
                                }
                            break;
                        }
                    break;
                    case 'forgot':
                        switch (this.step) {
                            case 1:
                                if (!this.data.email || !this.validEmail(this.data.email)) {
                                    this.step--
                                } else {
                                    this.loadSpinner = true;
                                    this.$api.user.sendCode({email: this.data.email}).then((r) => {
                                        if (r.data?.sucess) {
                                            this.description = r.data.sucess_text;
                                        } else {
                                            this.step--;
                                            this.error = 'Ошибка отправки кода';
                                        }
                                        this.checkErrors(r.data);
                                    }).catch((e) => {
                                        this.step--;
                                        this.error = 'Ошибка отправки кода';
                                        this.checkErrors(e.response.data);
                                    }).finally(() => {
                                        this.loadSpinner = false;
                                    });
                                }
                            break;
                            case 2:
                                if (!this.data.code) {
                                    this.step--
                                } else {
                                    this.loadSpinner = true;
                                    this.$api.user.checkCode({
                                        email: this.data.email,
                                        code: this.data.code,
                                    }).then((r) => {
                                        if (!r.data?.sucess) {
                                            this.step--;
                                            this.error = 'Ошибка кода';
                                        }
                                        this.checkErrors(r.data);
                                    }).catch((e) => {
                                        this.step--;
                                        this.error = 'Ошибка кода';
                                        this.checkErrors(e.response.data);
                                    }).finally(() => {
                                        this.loadSpinner = false;
                                    });
                                }
                            break;
                            case 3:
                                if (!this.data.password || this.data.password != this.data.repassword) {
                                    this.step--
                                } else {
                                    this.loadSpinner = true;
                                    this.$api.user.restore({
                                        email: this.data.email,
                                        code: this.data.code,
                                        password: this.data.password,
                                    }).then((r) => {
                                        this.step--;
                                        if (r.data?.sucess) {
                                            this.action = 'auth';
                                            this.step = 0;
                                        } else {
                                            this.error = 'Ошибка регистрации';
                                        }
                                        this.checkErrors(r.data);
                                    }).catch((e) => {
                                        this.step--;
                                        this.error = 'Ошибка регистрации';
                                        this.checkErrors(e.response.data);
                                    })
                                    .finally(() => {
                                        this.loadSpinner = false;
                                    });
                                }
                            break;
                        }
                    break;
                }
            },
        },
    }
</script>
