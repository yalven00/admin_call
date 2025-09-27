<template>
    <v-expansion-panels>
        <v-expansion-panel>
            <v-expansion-panel-header>Уведомления</v-expansion-panel-header>
            <v-expansion-panel-content>
                <notifications-settings/>
            </v-expansion-panel-content>
        </v-expansion-panel>
        <v-expansion-panel>
            <v-expansion-panel-header>Привилегии</v-expansion-panel-header>
            <v-expansion-panel-content>
                <permissions-settings/>
            </v-expansion-panel-content>
        </v-expansion-panel>
    </v-expansion-panels>
</template>

<script>
    import NotificationsSettings from "./components/NotificationsSettings"
    import PermissionsSettings from "./components/PermissionsSettings"

    export default {
        components: {NotificationsSettings, PermissionsSettings}
    }
</script>
