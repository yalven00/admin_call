import matrix from 'matrix-js-sdk'

const matrixClient = {
    createClient(user, crypto) {
        let options = {
            baseUrl: process.env.MIX_MATRIX_BASE_URL,
            userId: user.matrix_user,
            accessToken: user.matrix_token,
            deviceId: user.matrix_device,
            useAuthorizationHeader: true,
        };

        if (crypto) {
            options.cryptoStore = new matrix.MemoryCryptoStore()
        }
        
        const matrixClient = matrix.createClient(options);

        matrixClient.on("RoomMember.membership", (event, member) => {
            if (member.membership === "invite" && member.userId === matrixClient.credentials.userId) {
                matrixClient.joinRoom(member.roomId).then(() => {
                    //console.log("Auto-joined %s", member.roomId);
                }).catch(() => {});
            }
        });

        if (crypto) {
            matrixClient.initCrypto()
                .then((res) => {
                    /*matrixClient.prepareKeyBackupVersion(null).then(info => {
                        console.log('!!!info', info);
                        matrixClient.createKeyBackupVersion(info).then(res => {
                            console.log('!!!res', res);
        
                        }).catch(e => console.log('!!!e createKeyBackupVersion', e))
                    }).catch(e => console.log('!!!e prepareKeyBackupVersion', e))*/
                    matrixClient.startClient().then(() => {
                        matrixClient.setGlobalErrorOnUnknownDevices(false);
                    });
                })
        } else {
            matrixClient.startClient();
        }


        console.log('!!!matrixClient', matrixClient);

        // matrixClient.initCrypto()
        //     .then(() => matrixClient.setGlobalErrorOnUnknownDevices(false))
        //     .then(() => matrixClient.startClient({ initialSyncLimit: 20 }))
        //     .then(() => matrixClient)

        return matrixClient;
    },
}

export default matrixClient