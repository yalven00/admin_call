import Vue from 'vue'

Vue.directive('date-time', function (el, binding) {
    el.innerHTML = binding.value ? moment.utc(binding.value).local().format('LTS') + " <br/>" + moment.utc(binding.value).local().format('DD.MM.YYYY')  : '';
});
Vue.directive('date', function (el, binding) {
    el.innerHTML = binding.value ? moment.utc(binding.value).local().format('DD.MM.YYYY')  : '';
});
