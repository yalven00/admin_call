<template>
    <div class="task-card-info__tool-item-area list-events">

        <div v-for="event in events" class="list-events-item childe-hover tooltip-available">
            <div class="list-events-item-left">
                <i class="event-status icon-ellipse purple-icon tooltipe-hover" data-tooltip="type-event" data-type-tooltipe="bottom"></i>
                <div class="event-name">{{ event.title }}</div>
                <div class="event-date">{{ event.date }}</div>
                <div class="event-time">{{ event.time_start }} - {{ event.time_end }}</div>
                <div class="event-point tooltipe-hover" data-tooltip="location" data-type-tooltipe="bottom">
                    <i class="icon-location"></i>
                    <div class="event-point-name">{{ event.location }}</div>
                </div>
            </div>

            <div class="list-events-item-right">
                <div class="active-user-task__img detail-task__users__autor">
                    <chat-avatar :user="user" :key="index" v-for="(user, index) in event.members"/>

                    <div v-if="false" class="active-user-task__img-item" style="background-image: url('/img/user.jpeg');"></div>
                    <div v-if="false" class="active-user-task__img-item" style="background-image: url('/img/user.jpeg');"></div>
                    <div v-if="false" class="active-user-task__img-item" style="background-image: url('/img/user.jpeg');"></div>
                </div>
            </div>
            <span class="tooltipe tooltipe-air tooltipe-location">{{ event.location }}</span>
            <span class="tooltipe tooltipe-air tooltipe-type-event">{{ event.type_name }}</span>
        </div>




        <div v-if="false" class="list-events-item childe-hover tooltip-available">
            <div class="list-events-item-left">
                <i class="event-status icon-ellipse tiffany-icon tooltipe-hover" data-tooltip="type-event" data-type-tooltipe="bottom"></i>
                <div class="event-name">Обсуждение комиссии</div>
                <div class="event-date">21 окт</div>
                <div class="event-time">9:00 - 9:30</div>

            </div>

            <div class="list-events-item-right">
                <div class="active-user-task__img">
                    <div class="active-user-task__img-item" style="background-image: url('/img/user.jpeg');"></div>
                    <div class="active-user-task__img-item" style="background-image: url('/img/user.jpeg');"></div>
                    <div class="active-user-task__img-item" style="background-image: url('/img/user.jpeg');"></div>
                </div>
                <div class="event-check tooltipe-hover" data-tooltip="check-event" data-type-tooltipe="bottom">
                    <i class="icon-active-yes"></i>
                </div>
            </div>

            <span class="tooltipe tooltipe-air tooltipe-type-event">Оффлайн</span>
            <span class="tooltipe tooltipe-air tooltipe-check-event">Участвую</span>
        </div>

        <div v-if="false"  class="list-events-item childe-hover tooltip-available">
            <div class="list-events-item-left">
                <i class="event-status icon-ellipse tiffany-icon"></i>
                <div class="event-name">Обсуждение комиссии</div>
                <div class="event-date">21 окт</div>
                <div class="event-time">9:00 - 9:30</div>

            </div>

            <div class="list-events-item-right">
                <div class="active-user-task__img">
                    <div class="active-user-task__img-item" style="background-image: url('/img/user.jpeg');"></div>
                    <div class="active-user-task__img-item" style="background-image: url('/img/user.jpeg');"></div>
                    <div class="active-user-task__img-item" style="background-image: url('/img/user.jpeg');"></div>
                </div>
                <div class="event-no-check">
                    <i class="icon-times tooltipe-hover" data-tooltip="check-event" data-type-tooltipe="bottom"></i>
                </div>
            </div>

            <span class="tooltipe tooltipe-air tooltipe-check-event">Не участвую</span>
        </div>

        <div v-if="false"  class="list-events-item childe-hover events-call">
            <div class="list-events-item-left">
                <i class="event-status icon-ellipse tiffany-icon"></i>
                <div class="event-name">Обсуждение комиссии</div>
                <div class="event-date">21 окт</div>
                <div class="event-time">9:00 - 9:30</div>

            </div>

            <div class="list-events-item-right">
                <div class="call-task">
                    <i aria-hidden="true" class="icon-phone"></i>
                    <span class="call-task__time">00:12</span>
                    <div class="info-group__count">
                        <i class="icon-users-alt"></i>3
                    </div>
                </div>
                <div class="event-check">
                    <i class="icon-active-yes"></i>
                </div>

            </div>
        </div>

        <div v-if="false"  class="more-btn-width">Еще 7 мероприятий</div>
    </div>
</template>

<script>

import {mapActions} from "vuex";
import ChatAvatar from "@/components/chat/ChatAvatar.vue";

export default {
    name: "list-events",
    components: {
        ChatAvatar,
    },
    props: {
        events: Array,
    },
    mounted() {
    },
    data() {
        return {
        };
    },
    methods: {
        ...mapActions({
        }),
        closeModal() {
            this.$emit('close-form-modal');
        },
    },
};
</script>

<style scoped>

</style>
