import {getConf} from './common';

export default {
    newCall: data => axios.post(`calls`, data, getConf()), 
    updateCall: (callId, data) => {
        if (!callId) {
            return;
        }
        return axios.patch(`calls/${callId}`, data, getConf());
    }, 
    getSipsByMatrixIds: data => axios.post(`calls/sips/by-matrix`, data, getConf()), 
    getSipRoomByMatrixId: roomId => axios.post(`asterisk/by_matrix/${roomId}`, {}, getConf()), 
    removeSipRoomByMatrixId: roomId => axios.delete(`asterisk/by_matrix/${roomId}`, getConf()), 
    removeSipRoom: number => axios.delete(`asterisk/rooms_online/${number}`, getConf()), 
    getRoomsOnline: () => axios.get(`asterisk/rooms_online`, getConf()),
    join: (data, onmessage) => {
        let socket = new WebSocket(process.env.MIX_WEBSOCKETS_URL);
        socket.onmessage = (message) => onmessage(message);
        socket.onopen = function() {
            socket.send(JSON.stringify(Object.assign({action: 'join'}, data)));
        };
        return socket;
    },
    getParticipants: room => axios.get(`asterisk/participants`, getConf({params: {room}})),
    getParticipant: label => axios.get(`asterisk/participants/${label}`, getConf()),
};
