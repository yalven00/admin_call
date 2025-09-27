<script>
    import Validatable from '@/mixins/Validatable.js';

    export default {
        extends: require('./CRUD.vue').default,
        props: ['editItem', 'opened', 'resourceErrors', 'resourcePath', 'formData'],
        data() {
            return {
                item: this.editItem,
                loadingItem: false,
                objectAttrs: [],
            }
        },
        mixins: [Validatable],
        watch: {
            item: function () {
                this.$emit('changed', this.item);
            },
            editItem: function () {
                this.item = this.editItem;
            },
            opened: function () {
                if (this.opened){
                    this.$emit('opened');
                }
            }
        },
        created() {
            if (this.resourceErrors) {
                this.errors = this.resourceErrors;
            }
        },
        mounted() {
            this.$emit('opened');
        },
        methods: {
            validate(){
                return this.$refs.form !== undefined && this.$refs.form.validate();
            },
            isEdit() {
                return this.item.id !== undefined;
            },
            save() {
                if (!this.validate()){
                    return;
                }
                this.$emit('save', this.item);
            },
            cancel() {
                this.$emit('cancel');
            },
            loadItem(path) {
                if (path === undefined) {
                    path = this.resourcePath + "/" + this.item.id;
                }
                this.loadingItem = true;
                this.axios.get(path)
                    .then(response => {
                        this.item = response.data;

                        _.forEach(this.objectAttrs, attr => {
                            this.item[attr] = this.item[attr] === null ? {} : this.item[attr];
                        })
                    })
                    .finally(() => {
                        this.loadingItem = false;
                    });
            }
        }
    }
</script>
