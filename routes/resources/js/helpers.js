import md5 from 'md5'
export default {
    translateItems(items, langKey) {
        return _.map(items, (item) => {
            return {
                text: Lang.get(`app.${langKey}.${item}`),
                value: item
            }
        })
    },
    firstImgUrl(images) {
        return images && images[0] && images[0].path ? this.makeImgUrl(images[0].path) : '';
    },
    singleImgUrl(image) {
        return image && image.path ? this.makeImgUrl(image.path) : '';
    },
    makeImgUrl(path) {
        return '/api/img/' + path;
    },

    escapeXmlTags(value) {
        if (value) {
            var escapedValue = value.replace(new RegExp('<', 'g'), '&lt');
            escapedValue = escapedValue.replace(new RegExp('>', 'g'), '&gt');
            return escapedValue;
        }
    },
    parseTime(jsonDate) {
        var when = new Date();
        if (jsonDate) {
            when = new Date(jsonDate);
        }
        return when.toLocaleTimeString('ru', {hour: '2-digit', minute: '2-digit'});
    },
    firstChar(string = '') {
        if (!string) {
            string = '';
        }
        return string.replace(/<[^>]*>?/gm, '').substr(0, 1).toUpperCase();
    },
    noSubmit(e) {
        e.preventDefault();
    },
    colorFromString(string = '') {
        return '#' + md5(string).substr(0, 6);
    },
    scrollChat(roomName = '') {
        setTimeout(() => {
            if (document.getElementById('chatroom_' + roomName)) {
                document.getElementById('chatroom_' + roomName).scrollTop = document.getElementById('chatroom_' + roomName)?.scrollHeight;
            }
        }, 500);
    },
    md5(string = '') {
        return md5(string);
    },
    getSessionId(val) {
        return md5('' + val + '_' + (new Date()).getTime());
    },
    viewAsUser(that, user, replace = true) {
        if (!sessionStorage.getItem('view_as_user') || sessionStorage.getItem('view_as_user') == user.id) {
            user.session_id = this.getSessionId(user.id);
            sessionStorage.setItem('view_as_user', user.id);
            if (!!user?.token) {
                sessionStorage.setItem('view_as_user_token', user.token);
            } else {
                sessionStorage.removeItem('view_as_user_token');
            }
            that.$root.user = user;
            that.$store.commit('user', user);
        } else {
            axios.get('/users/' + (replace ? user.id : sessionStorage.getItem('view_as_user'))).then(response => {
                sessionStorage.setItem('view_as_user', response.data.id);
                this.viewAsUser(that, response.data);
            });
        }
        if (!!sessionStorage.getItem('view_as_user_token')) {
            let authTimer = null;
            if (!!sessionStorage.getItem('view_as_user_timer')) {
                authTimer = sessionStorage.getItem('view_as_user_timer');
                clearTimeout(authTimer);
            }
            authTimer = setInterval(() => {
                axios.get(`auth/refresh`, {headers: {Authorization: 'Bearer ' + sessionStorage.getItem('view_as_user_token')}}).then(request => {
                    if (!!request?.headers?.authorization) {
                        sessionStorage.setItem('view_as_user_token', request.headers.authorization);
                    } else {
                        sessionStorage.removeItem('view_as_user_token');
                    }
                });
            }, 30000);
            sessionStorage.setItem('view_as_user_timer', authTimer);
        }
    },
    getCookie(name) {
        let matches = document.cookie.match(new RegExp(
          "(?:^|; )" + name.replace(/([\.$?*|{}\(\)\[\]\\\/\+^])/g, '\\$1') + "=([^;]*)"
        ));
        return matches ? decodeURIComponent(matches[1]) : undefined;
    },
    setCookie(name, value, options = {}) {

        options = {
            path: '/',
            ...options
        };
      
        if (options.expires instanceof Date) {
            options.expires = options.expires.toUTCString();
        }
      
        let updatedCookie = encodeURIComponent(name) + "=" + encodeURIComponent(value);
      
        for (let optionKey in options) {
            updatedCookie += "; " + optionKey;
            let optionValue = options[optionKey];
            if (optionValue !== true) {
                updatedCookie += "=" + optionValue;
            }
        }
      
        document.cookie = updatedCookie;
    },
    deleteCookie(name) {
        setCookie(name, "", {
            'max-age': -1
        })
    }
}
