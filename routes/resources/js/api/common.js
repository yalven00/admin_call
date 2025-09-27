export const getConf = (config = {}) =>
    Object.assign(config, !!sessionStorage.getItem('view_as_user_token') ?
        {headers: Object.assign(config?.headers ? config.headers : {},
                {Authorization: 'Bearer ' + sessionStorage.getItem('view_as_user_token')}
            )
        } : {});

export const files = (formData) => axios.post(`files`, formData, getConf({headers: {'Content-Type': 'multipart/form-data'}}));
export const removeFile = id => axios.delete(`files/${id}`, getConf());

export default {getConf, files, removeFile}
