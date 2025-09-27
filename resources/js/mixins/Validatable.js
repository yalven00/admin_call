export default {
    data() {
        return {
            requiredRule: v => !!v || 'Обязательно для заполнения',
            emailRule: v => /.+@.+/.test(v) || 'Неверный формат e-mail',
            passwordRule: (v) => (!v || v && v.length >= 6) || 'Пароль должен быть не менее 6 символов',
        }
    }
}