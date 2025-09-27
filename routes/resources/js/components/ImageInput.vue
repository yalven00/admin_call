<template>
    <div>
        <v-row>
            <v-col>
                <div v-if="tempUrl">

                    <v-img :src="tempUrl"
                           class="mb-2"
                           aspect-ratio="1"
                           max-width="200"
                           max-height="200">
                        <v-container>
                            <v-speed-dial
                                v-model="fab"
                                direction="bottom"
                                transition="scale"
                                style="float:right"
                            >
                                <template v-slot:activator>
                                    <v-btn
                                        color="grey darken-2"
                                        dark
                                        fab
                                        x-small
                                    >
                                        <v-icon x-small v-if="fab">
                                            close
                                        </v-icon>
                                        <v-icon x-small v-else>
                                            more_vert
                                        </v-icon>
                                    </v-btn>
                                </template>
                                <v-tooltip top>
                                    <template v-slot:activator="{ on }">
                                        <v-btn
                                            color="blue darken-2"
                                            fab
                                            dark
                                            x-small
                                            v-on="on"
                                            @click.stop="showEdit= !showEdit"
                                        >
                                            <v-icon small>
                                                edit
                                            </v-icon>
                                        </v-btn>
                                    </template>
                                    <span>Редактировать Alt</span>
                                </v-tooltip>

                                <v-tooltip top>
                                    <template v-slot:activator="{ on }">
                                        <v-btn
                                            color="green darken-2"
                                            fab
                                            dark
                                            x-small
                                            v-on="on"
                                            :href="tempUrl"
                                            target="_blank"
                                          >
                                            <v-icon small>
                                                file_download
                                            </v-icon>
                                        </v-btn>
                                    </template>
                                    <span>Скачать</span>
                                </v-tooltip>
                                <remove-button @confirmed="removeImage()"/>
                            </v-speed-dial>

                        </v-container>

                    </v-img>
                </div>
                <v-file-input v-model="file"
                              accept="image/png, image/jpeg, image/bmp"
                              placeholder="Выберете изображение"
                              prepend-icon="mdi-camera"
                              :label="label"></v-file-input>
            </v-col>
            <v-col v-if="tempUrl && showEdit">
                <v-text-field  v-model="image.alt" label="Атрибут alt"></v-text-field>
            </v-col>
        </v-row>
    </div>
</template>

<script>
    export default {
        components: {
            'remove-button': require('@/components/buttons/RemoveButton.vue').default,
        },
        props: ['label', 'value'],
        model: {
            prop: "value",
            event: "input"
        },
        mounted() {
            this.checkValue();
        },
        watch: {
            file() {
                if (this.file){
                    let reader = new FileReader();
                    reader.onload = (e) => {
                        this.tempUrl = e.target.result;
                        this.image.file = this.file;
                    };
                    reader.readAsDataURL(this.file);
                }
            },
            value() {
                this.checkValue();
            },
            image() {
                this.$emit('input', this.image);
            },
            tempUrl() {
                this.image.url = this.tempUrl;
            }
        },
        data() {
            return {
                'file': null,
                image: {},
                tempUrl: null,
                fab: false,
                showEdit: false,
            }
        },
        methods: {
            removeImage() {
                this.tempUrl = null;
                this.file = null;
                this.image = {};
            },
            checkValue() {
                if (this.value) {
                    this.image = this.value;
                    this.tempUrl = this.image.url;
                }
                else {
                    this.image = {};
                }
            }
        }
    }
</script>
