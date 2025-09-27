import { getConf } from './common'

export default {
    getRoom: roomId => axios.get(`chatrooms/${roomId}`, getConf()),
    setRoom: data => axios.post(`chatrooms`, data, getConf()),
    getMembers: (roomId, search) => axios.get(`chatrooms/${roomId}/joins` + (search && search != '' ? `?search=${search}` : ''), getConf()),
    setMembers: (roomId, members) => axios.post(`chatrooms/${roomId}/joins`, {members}, getConf()),
    rooms: (type, search) => axios.get(`chatrooms?filter=${type}` + (search && search != '' ? `&search=${search}` : ''), getConf()),
    leave: roomId => axios.get(`chatrooms/${roomId}/leave`, getConf()),
    setFile: (roomId, formData) => axios.post(`chatrooms/${roomId}/files`, formData, getConf({headers: {'Content-Type': 'multipart/form-data'}})),
    readMessages: (roomId, dec) => axios.post(`chatrooms/${roomId}/read_messages` + (dec ? `&dec=${dec}` : ''), getConf()),
    sendMessage: (roomId, message) => axios.post(`chatrooms/${roomId}/messages`, message, getConf()),
    print: roomId => axios.post(`chatrooms/${roomId}/print`, {}, getConf()),
};
