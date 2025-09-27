import Vue from 'vue';

const has = Object.prototype.hasOwnProperty

class CallError extends Error {
    constructor(errorCode, message) {
        super(message)
        this.name = this.constructor.name
        this.message = message
        this.errorCode = errorCode
    }
}

const CallService = {
    createCall: async function(newCall) {
        const data = {
            type: newCall.type,
            status: newCall.status,
            start_time: newCall.startTime,
        }

        if (has.call(newCall, 'ringTime')) {
            data.ring_time = newCall.ringTime
        }

         try {
             return await Vue.api.call.newCall(data).then(res => res.data);
         } catch (error) {
             throw new CallError(error.response, error.response)
         }
    },

    updateCall: async function(callInfo) {
        const data = {}

        if (has.call(callInfo, 'status')) {
            data.status = callInfo.status
        }

        if (has.call(callInfo, 'talkTime')) {
            data.talk_time = callInfo.talkTime
        }

        if (has.call(callInfo, 'ringTime')) {
            data.ring_time = callInfo.ringTime
        }

        if (has.call(callInfo, 'endTime')) {
            data.end_time = callInfo.endTime
        }


        try {
            await Vue.api.call.updateCall(callInfo.callId, data); //.then(res => res.data)
            // return await ;
        } catch (error) {
            console.log("error");
            console.log(error);
            throw new CallError(error.response, error.response)
        }
    },

    getSipNumbersByMatrixIds: async function(matrixIds) {
        const data = {}
        data['id'] = {};
        matrixIds.forEach((e, i) => data['id'][i] = e)

        try {
             return await Vue.api.call.getSipsByMatrixIds(data).then(res => res.data);
        } catch (error) {
            throw new CallError(error.response, error.response)
        }
    },

    getIncomingCallInfo: async function(phone) {
        const urlFilter = `users?filter[sip]=`+phone;
        try {
             return await Vue.api.user.getUsers(urlFilter).then(res => res.data.data[0]);
        } catch (error) {
            throw new CallError(error.response, error.response)
        }
    },
}

export default CallService
export { CallService, CallError }
