window.addEventListener("load", function(){
   let more_message = document.querySelector('.chat_cart__more-message');
   if(more_message) {
       more_message.addEventListener('click', function () {
           more_message.previousElementSibling.classList.add('show-all-text');
           more_message.classList.add('show-none');
       })
   }


    // let input_send = document.querySelectorAll('.send-message input');
    // if(input_send.length) {
    //     input_send.forEach(box => {
    //
    //         box.addEventListener('focus', () => {
    //             box.closest('.send-message').classList.add('send-message__active');
    //         });
    //
    //         box.addEventListener('focusout', () => {
    //             box.closest('.send-message').classList.remove('send-message__active');
    //             ;
    //         });
    //     });
    // }

    document.addEventListener('click', event => {
        if(event.target.closest('.send-message')) {
            event.target.closest('.send-message').classList.add('send-message__active', 'send-message__can-send');
            // document.querySelector('.send-message').classList.add('send-message__active');
        } else {
            const elemActiveInput = document.querySelector('.send-message.send-message__active');
            if(elemActiveInput) {
                elemActiveInput.classList.remove('send-message__active');
                if (elemActiveInput && elemActiveInput.children.length < 3) {
                    elemActiveInput.classList.remove('send-message__can-send');
                }
            }
        }
    })

    const elements = document.querySelectorAll('.btn-active-menu');

    function toggleOpen(e) {
        e.stopPropagation();
        this.classList.toggle('active');
        elements.forEach(ele => {
            if (ele !== this) {
                ele.classList.remove('active');
                const cart_active_menu = ele.querySelector('.chat_cart__active_menu');
                if(cart_active_menu) {
                    cart_active_menu.classList.remove('active_menu-show');
                }
            }
        });
    }

    elements.forEach(ele => ele.addEventListener('click', toggleOpen));

    document.addEventListener('click', e => {
        if(!e.target.closest('.btn-active-menu')) {
            elements.forEach(box => {
                box.classList.remove('active');
                let active_menu = box.querySelector('.chat_cart__active_menu');
                if(active_menu) {
                    active_menu.classList.remove('active_menu-show');
                }
            });
        }

    })


    let childe_hover = document.querySelectorAll('.childe-hover');
    if(childe_hover.length) {
        childe_hover.forEach(box => {
            box.addEventListener('mouseover', () => {
                const parent_chat =  box.closest('.chat_cart');
                if(parent_chat) parent_chat.classList.add('no-hover');

                const parent_galery =  box.closest('.chat_cart__galery-item');
                if(parent_galery) parent_galery.classList.add('no-hover');

                const parent_hover =  box.closest('.parent-hover');
                if(parent_hover) parent_hover.classList.add('no-hover');
            });

            box.addEventListener('mouseout', () => {
                // box.closest('.chat_cart').classList.remove('no-hover');
                // box.closest('.chat_cart__galery-item').classList.remove('no-hover');

                const parent_chat =  box.closest('.chat_cart');
                if(parent_chat) parent_chat.classList.remove('no-hover');

                const parent_galery =  box.closest('.chat_cart__galery-item');
                if(parent_galery) parent_galery.classList.remove('no-hover');

                const parent_hover =  box.closest('.parent-hover');
                if(parent_hover) parent_hover.classList.remove('no-hover');
            });
        });
    }

    let tooltype_name = document.querySelectorAll('.tooltipe-hover');
    if(tooltype_name.length) {
        tooltype_name.forEach(box => {
            let data_tooltipe = box.getAttribute('data-tooltip');

            box.addEventListener('mouseover', () => {
                let parent = box.closest('.chat_cart');
                    if(!parent) {
                        parent = box.closest('.tooltip-available');
                    }
                if(parent) {
                    let tooltipe_elem = parent.querySelector('.tooltipe-' + data_tooltipe);
                    if (tooltipe_elem) {
                        tooltipe_elem.classList.add('tooltipe-active');

                        let coords = box.getBoundingClientRect();

                        let left = coords.left + (box.offsetWidth - tooltipe_elem.offsetWidth) / 2;

                        if (left < 0) left = 0; // не заезжать за левый край окна
                        let top = coords.top;

                        if(box.getAttribute('data-type-tooltipe') == 'bottom') {
                            top = coords.top + box.offsetHeight + 5;
                        } else {
                           top = coords.top - tooltipe_elem.offsetHeight - 5;
                        }

                        if (top < 0) { // если подсказка не помещается сверху, то отображать её снизу
                            top = coords.top + box.offsetHeight - 5;
                        }

                        tooltipe_elem.style.left = left + 'px';
                        tooltipe_elem.style.top = top + 'px';
                    }
                }
            });

            box.addEventListener('mouseout', () => {
                let parent = box.closest('.chat_cart');
                if(!parent) {
                    parent = box.closest('.tooltip-available');
                }
                if(parent) {
                    let tooltipe_elem = parent.querySelector('.tooltipe-' + data_tooltipe);
                    if (tooltipe_elem) {
                        tooltipe_elem.classList.remove('tooltipe-active');
                    }
                }
            });
        });
    }

    let btn_open_window = document.querySelector('.open-all-window'),
        modal = document.querySelector('.call-modal');
    if(btn_open_window) {
        btn_open_window.addEventListener('click', function () {
            modal.classList.toggle('extended-modal');
            modal.classList.toggle('call-group__small');
            if(modal.classList.contains("extended-modal")) {
                btn_open_window.innerHTML = '<i class="icon-compress"></i><span class="tooltipe">Свернуть в окно</span>';
            } else {
                btn_open_window.innerHTML = '<i class="icon-focus"></i><span class="tooltipe">Развернуть на весь экран</span>';
            }
        })
    }

    let open_user_list = document.querySelector('.open-user-list');
    if(open_user_list) {
        open_user_list.addEventListener('click', function () {
            // this.classList.toggle('btn__not-bg__active');
            modal.classList.toggle('open-modal-user-list');
        })
    }



    let btn_action = document.querySelectorAll('.btn__action');
    btn_action.forEach(btn => {
        btn.addEventListener('click', function () {
            btn.classList.toggle('btn__not-bg__active');
            let attr_data = btn.getAttribute('data-tooltipe');
            let childTooltipe = btn.querySelector('.tooltipe');
            btn.setAttribute('data-tooltipe', childTooltipe.innerHTML);
            btn.querySelector('.tooltipe').innerHTML = attr_data;

        })
    });


    // открытие формы поиска
    let search_form = document.querySelector('.open-search-form');
    if(search_form) {
        search_form.addEventListener('click', function () {
            console.log('ff');
            const parent = search_form.closest('.search-form');
            search_form.closest('.search-form').classList.toggle('search-form__active');
            search_form.closest('.search-block').classList.toggle('search-block__active');
            parent.querySelector('.inpt-search').focus();
        })
    }

    //закрытие формы поиска после ухода с фокуса
    // let inpt_search = document.querySelector('.search-form .inpt-search');
    // if(inpt_search) {
    //
    //     inpt_search.addEventListener('focusout', () => {
    //         if(inpt_search.value == '') {
    //             inpt_search.closest('.search-form').classList.remove('search-form__active');
    //             inpt_search.closest('.search-block').classList.remove('search-block__active');
    //         }
    //     });
    // }
    //
    let inpt_search_group  = document.querySelector('.search-form__group .inpt-search')
        if(inpt_search_group) {
            inpt_search_group.addEventListener('click', () => {
                inpt_search_group.closest('.search-form').classList.add('search-form__active')
            })
        }


    //переключение вида списков в админ панели
    let type_show_list = document.querySelectorAll('.type-show-list');
    type_show_list.forEach(btn => {
        btn.addEventListener('click', function () {
            let active_btn = document.querySelector('.type-show-list.btn__not-bg__active')

            active_btn.classList.toggle('btn__not-bg__active');
            document.querySelector('.admin-user-block').classList.remove(`admin-user-${active_btn.getAttribute('data-type')}`);

            btn.classList.toggle('btn__not-bg__active');
            document.querySelector('.admin-user-block').classList.add(`admin-user-${btn.getAttribute('data-type')}`)

        })
    });


    // событие клика по карточке пользователя
    let user_card = document.querySelectorAll('.admin-user-block-list .chat_cart');
    user_card.forEach(user => {
        user.addEventListener('click', function (e) {

            let active_user = document.querySelector('.admin-user-block-list .chat_cart.chat_cart__active');
            if(active_user) {
                active_user.classList.remove('chat_cart__active')
            }
            document.querySelector('.admin-panel .content-all-area').classList.add('chat-content__2-3');
            document.querySelector('.admin-panel .content-info').classList.add('show-info');
            user.classList.add('chat_cart__active');
        });
    })

    //закрыти окна информации
    let admin_panel_close = document.querySelector('.admin-panel .content-info .close-btn');
    if(admin_panel_close) {
        admin_panel_close.addEventListener('click', function () {

            let active_user = document.querySelector('.admin-user-block-list .chat_cart.chat_cart__active');
            if(active_user) {
                active_user.classList.remove('chat_cart__active')
            }

            document.querySelector('.admin-panel .content-all-area').classList.remove('chat-content__2-3');
            document.querySelector('.admin-panel .content-info').classList.remove('show-info');
        })
    }

    // добавление новых контактов
    const add_contact_list = document.querySelectorAll('.add-contact-list .add-contact-list__item'),
          btn_add_contact = document.querySelector('.form-user__more-input .btn-active-menu');
    add_contact_list.forEach(item => {
        item.addEventListener('click', function () {
            let str = `<div class="form-user__base-input__item">\n` +
            `                <div class="text_online__bold">\n` +
            `                    ${item.textContent} <span class="remove-contact"><i class="icon-times"></i></span>\n` +
            `                </div>\n` +
            `                <input type="${item.getAttribute('data-type')}" name="departments" class="inpt">\n` +
            `          </div>`;

            console.log(item);
            btn_add_contact.insertAdjacentHTML("beforeBegin", str)
            // btn_add_contact.prepend(str);
        });
    });

    //ошибки в формах
    const submit = document.querySelectorAll('form .submit');
     submit.forEach(item => {
        item.addEventListener('click', function (evt) {

            Array.from(document.querySelectorAll('.input-error-text')).forEach(el => el.remove());
            const form = item.closest('form');

            const inputs = form.querySelectorAll('input.inpt[required]');

            inputs.forEach(input => {
                if(input.value == '') {
                    input.classList.add('input-error');
                    input.insertAdjacentHTML("afterEnd", '<span class="input-error-text">Обязательно для заполнения</span>')
                }
            })
        })
    });


     //событие с пуш уведмлением


    const send_sms = document.querySelector('.user-info-block__send-sms');
    if(send_sms) {
        send_sms.addEventListener('click', function () {

            let push = document.createElement('div');
            push.className = "push-event";
            push.innerHTML = "СМС с приглашением отправлено";

            document.body.append(push);
        })
    }


    // показать/скрыть пароль
    let show_password = document.querySelectorAll('.show-password');
    if(show_password) {

        show_password.forEach(item => {
            item.addEventListener('click', () => {
                let parent = item.closest('.form-input-area');
                var input = parent.querySelector('input');
                if (input.getAttribute('type') == 'password') {
                    item.classList.add('view');
                    input.setAttribute('type', 'text');
                } else {
                    item.classList.remove('view');
                    input.setAttribute('type', 'password');
                }
            })
        });
    }


    //имитация поиска
    let input_serch_group = document.querySelector('.search-form__group .inpt-search');
    let list_group = document.querySelectorAll('.group-list-area .menu-list-link li');
    if(input_serch_group) {
        input_serch_group.addEventListener('input', function () {
            let value_input = this.value;
            let count = false;
            let no_search = document.querySelector('.no-search-group');

            if (no_search) {
                no_search.remove();
            }

            list_group.forEach(item => {
                let text = item.querySelector('.menu-list-link__title').textContent;
                if (text.indexOf(value_input) < 0) {
                    item.style.display = 'none';
                } else {
                    count = true;
                    item.style.display = 'block';
                }
            });

            if (!count) {
                let list_area = document.querySelector('.group-list-area .menu-list-link');

                list_area.insertAdjacentHTML("afterEnd", '<span class="no-search-group">Ничего не найдено</span>')
            }
        });
    }



//    костомизация аудио плеера

    const playBtns = document.querySelectorAll('.chat-player__play-btn');

    if(playBtns) {
        playBtns.forEach(playBtn => {
            const parentElAudio = playBtn.closest('.chat-player-area');

            const audioEl = parentElAudio.querySelector('.chat-audio-tag');
            const playTime = parentElAudio.querySelector('.chat-player__play-time');
            const playTimeAll = parentElAudio.querySelector('.chat-player__play-time-all');
            // const playBtn = document.querySelector('.chat-player__play-btn');
            const rangeActive = parentElAudio.querySelector('.range-move.active');

            var isPlaying = false;

            let durationInfo = secondToTime(audioEl.duration);
            playTimeAll.innerHTML = durationInfo.minutes + ':' + durationInfo.seconds;

            audioEl.addEventListener('loadedmetadata', () => {
                playTimeAll.innerHTML = durationInfo.minutes + ':' + durationInfo.seconds;
            })

            playBtn.addEventListener("click", () => {

                if (isPlaying) {
                    audioEl.pause();
                    isPlaying = false;
                    playBtn.innerHTML = '<i class="icon-play-video"></i>';
                } else {
                    allPauseAudio ();
                    audioEl.play();
                    isPlaying = true;
                    playBtn.innerHTML = '<i class="icon-pause-video"></i>';
                }

            });

            audioEl.addEventListener("ended", () => {
                playBtn.innerHTML = '<i class="icon-play-video"></i>';
            });

            //функция вывода текущего времени воспроизведения
            audioEl.addEventListener('timeupdate', () => {

                let sec_num = audioEl.currentTime;
                let timeInfo = (secondToTime(sec_num));
                let percent = sec_num * 100 / audioEl.duration;
                rangeActive.style.clipPath = `inset(0px ${100 - percent}% 0px 0px)`;
                playTime.innerHTML = timeInfo.minutes + ':' + timeInfo.seconds;
            });

            function secondToTime(sec_num) {
                let timeInfo = {};

                var hours = Math.floor(sec_num / 3600);
                var minutes = Math.floor((sec_num - (hours * 3600)) / 60);
                var seconds = sec_num - (hours * 3600) - (minutes * 60);
                seconds = Math.round(seconds);

                if (hours < 10) {
                    hours = "0" + hours;
                }
                if (minutes < 10) {
                    minutes = "0" + minutes;
                }

                if (seconds < 10) {
                    seconds = "0" + seconds;
                }

                timeInfo.seconds = seconds;
                timeInfo.minutes = minutes;
                timeInfo.hours = hours;

                return timeInfo;

            }

            function allPauseAudio () {
                const audioList = document.querySelectorAll('.chat-audio-tag');
                const playBtnList = document.querySelectorAll('.chat-player__play-btn');
                audioList.forEach(audio => {
                    audio.pause();
                })

                playBtnList.forEach(playBtn => {
                    playBtn.innerHTML = '<i class="icon-play-video"></i>';
                })
            }
        })
    }


    //кастомизация видео плеера


    const playVideoBtns = document.querySelectorAll('.chat-video__btn-play');

    if(playVideoBtns) {
        playVideoBtns.forEach(playBtn => {
            const parentElVideo = playBtn.closest('.chat-video-area');

            const videoEl = parentElVideo.querySelector('.chat-video-tag');
            const playTime = parentElVideo.querySelector('.chat-player__play-time');
            const playTimeAll = parentElVideo.querySelector('.chat-player__play-time-all');
            // const playBtn = document.querySelector('.chat-player__play-btn');
            // const rangeActive = parentElVideo.querySelector('.chat-video__time-gange');
            const rangeTime = parentElVideo.querySelector('.chat-video__time-range');
            const btnVolume = parentElVideo.querySelector('.chat-video__btn-volume');
            const volumeRange = parentElVideo.querySelector('.chat-video__volume-range');
            const btnExpand  = parentElVideo.querySelector('.chat-video__btn-expand');

            var isPlaying = false;

            let durationInfo = secondToTime(videoEl.duration);
            playTimeAll.innerHTML = durationInfo.minutes + ':' + durationInfo.seconds;
            rangeTime.max = Math.round(videoEl.duration);
            if(volumeRange.value == 0) {
                videoEl.volume = 0;
            }

            videoEl.addEventListener('loadedmetadata', () => {
                playTimeAll.innerHTML = durationInfo.minutes + ':' + durationInfo.seconds;
                rangeTime.max = Math.round(videoEl.duration);
                if(volumeRange.value == 0) {
                    videoEl.volume = 0;
                }
            })

            playBtn.addEventListener("click", (a) => {

                if (isPlaying) {
                    videoEl.pause();
                    isPlaying = false;
                    playBtn.innerHTML = '<i class="icon-play-video"></i>';
                } else {
                    allPauseAudio ();
                    videoEl.play();
                    isPlaying = true;
                    playBtn.innerHTML = '<i class="icon-pause-video"></i>';
                }

            });

            videoEl.addEventListener("ended", () => {
                playBtn.innerHTML = '<i class="icon-play-video"></i>';
            });

            //функция вывода текущего времени воспроизведения
            videoEl.addEventListener('timeupdate', () => {

                let sec_num = videoEl.currentTime;
                let timeInfo = (secondToTime(sec_num));
                let percent = sec_num * 100 / videoEl.duration;
                // rangeActive.style.clipPath = `inset(0px ${100 - percent}% 0px 0px)`;
                playTime.innerHTML = timeInfo.minutes + ':' + timeInfo.seconds;
                rangeTime.value = videoEl.currentTime;
            });

            function secondToTime(sec_num) {
                let timeInfo = {};

                var hours = Math.floor(sec_num / 3600);
                var minutes = Math.floor((sec_num - (hours * 3600)) / 60);
                var seconds = sec_num - (hours * 3600) - (minutes * 60);
                seconds = Math.round(seconds);

                if (hours < 10) {
                    hours = "0" + hours;
                }
                if (minutes < 10) {
                    minutes = "0" + minutes;
                }

                if (seconds < 10) {
                    seconds = "0" + seconds;
                }

                timeInfo.seconds = seconds;
                timeInfo.minutes = minutes;
                timeInfo.hours = hours;

                return timeInfo;

            }

            function allPauseAudio () {
                const audioList = document.querySelectorAll('.chat-audio-tag');
                const playBtnList = document.querySelectorAll('.chat-player__play-btn');
                audioList.forEach(audio => {
                    audio.pause();
                })

                playBtnList.forEach(playBtn => {
                    playBtn.innerHTML = '<i class="icon-play-video"></i>';
                })
            }


            //функция для вкл/выкл громкости
            btnVolume.addEventListener('click', () => {

                if(volumeRange.value == 0) {
                    volumeRange.value = 5;
                    videoEl.volume = 1;
                    btnVolume.innerHTML = '<i class="icon-sound"></i>';
                } else {
                    volumeRange.value = 0;
                    videoEl.volume = 0;
                    btnVolume.innerHTML = '<i class="icon-no-sound"></i>';
                }
            });

            btnExpand.addEventListener('click', () => {
                // videoEl.requestFullscreen();

                if(!btnExpand.classList.contains('full-open')) {
                    if (parentElVideo.requestFullscreen) {
                        parentElVideo.requestFullscreen();
                    } else if (parentElVideo.mozRequestFullScreen) {
                        parentElVideo.mozRequestFullScreen();
                    } else if (parentElVideo.webkitRequestFullscreen) {
                        parentElVideo.webkitRequestFullscreen();
                    }
                    btnExpand.classList.add('full-open');
                    btnExpand.innerHTML = '<i class="icon-collapse"></i>';
                } else {
                    if (document.exitFullscreen) {
                        document.exitFullscreen();
                    } else if (document.webkitExitFullscreen) {
                        document.webkitExitFullscreen();
                    } else if (document.mozCancelFullScreen) {
                        document.mozCancelFullScreen();
                    } else if (document.msExitFullscreen) {
                        document.msExitFullscreen();
                    }

                    btnExpand.classList.remove('full-open');
                    btnExpand.innerHTML = '<i class="icon-expand"></i>';
                }



            })


        })
    }



//переключение блоков из блока информации пользователя
    const save_block_btn = document.querySelectorAll('.user-save-block .menu-list-link__item');
    console.log(save_block_btn);

    if(save_block_btn) {
        save_block_btn.forEach(item => {

            item.addEventListener('click', () => {

                const save_block_type = item.getAttribute('data-type');
                // const parent = item.closest('.content-info').classList.add('hide-block-info');
                console.log(save_block_type);
                console.log(document.querySelector(`.content-info__element-${save_block_type}`));
                const save_dop_block = document.querySelector(`.content-info__element-${save_block_type}`);
                if(save_dop_block) {
                    item.closest('.content-info').classList.add('hide-block-info');
                    save_dop_block.classList.add('active-block-info');
                }
            })
        })
    }

    //возврат к информации пользователя
    const btn__to_back_info = document.querySelectorAll('.btn__to-back-info');
    btn__to_back_info.forEach(item => {
        item.addEventListener('click', () => {
            item.closest('.content-info__element').classList.remove('active-block-info');
            document.querySelector('.content-info.hide-block-info').classList.remove('hide-block-info');
        })
    })

    document.addEventListener('click', event => {
        if (event.target.closest(".chat_cart__galery-item__close")) {
            event.stopPropagation();
            event.target.closest('.chat_cart__galery-item').remove();
        }
    })

    document.addEventListener('click', event => {
        if (event.target.classList.contains('show-hierarchy') || event.target.closest('.show-hierarchy')) {
            event.target.closest('.hierarchy-btn').classList.add('active');
        }
    })



    document.addEventListener('mouseover', event => {
        let number;
        if (event.target.classList.contains('task-list__item')){
            number = event.target.dataset.numbertask;
        } else if (event.target.closest('.task-list__item')) {
            number = event.target.closest('.task-list__item').dataset.numbertask;
        } else if(event.target.classList.contains('task-name-area__item')) {
            number = event.target.dataset.numbetTask;

        } else if(event.target.closest('.task-name-area__item')) {
            number = event.target.closest('.task-name-area__item').dataset.numbertask;
        }

        let dataElementItem = document.querySelector(`.task-list__item[data-numbertask="${number}"]`);
        let dataElementName = document.querySelector(`.task-name-area__item[data-numbertask="${number}"]`);
        if(dataElementItem) {
            dataElementItem.classList.add('hover');
        }

        if(dataElementName) {
            dataElementName.classList.add('hover');
        }

    });

    document.addEventListener('mouseout', () => {
        let dataElementItem = document.querySelector('.task-list__item.hover')

        let dataElementName = document.querySelector('.task-name-area__item.hover');

        if(dataElementItem) {
            dataElementItem.classList.remove('hover');;
        }

        if(dataElementName) {
            dataElementName.classList.remove('hover');;
        }
    })

    const open_subtask = document.querySelectorAll('body .open__subtask');
    if(open_subtask) {
        open_subtask.forEach(item => item.addEventListener('click', event => {
            console.log('ggg');
            item.classList.toggle('active');
            let idParent = item.dataset.parent;
            let subtaskList = document.querySelectorAll(`.task-parent-area[data-parent="${idParent}"]`);
            subtaskList.forEach(subtask => subtask.classList.toggle('active'));
        }))
    }

});