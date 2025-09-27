import { getConf } from './common'

export default {
    importUsers: formData => axios.post(`user/import`, formData, getConf({headers: {'Content-Type': 'multipart/form-data'}})),
    //todo refactor - в 1 метод index
    find: search => axios.get(`user/find`, getConf({params: {search}})),
    getByMatrixUserId: userId => axios.get(`user/find`, getConf({params: {matrixUID: userId}})),
    getUsers: url => axios.get(url, getConf()),
    sendCode: formData => axios.get(`user/send_code`, {params: formData}),
    checkCode: formData => axios.post(`user/check_code`, formData),
    register: formData => {
        let fData = new FormData();
        for (var key in formData) {
            fData.append(key, formData[key]);
        }
        return axios.post(`user/register`, fData, {headers: {'Content-Type': 'multipart/form-data'}})
    },
    restore: formData => axios.post(`user/restore`, formData),
};
