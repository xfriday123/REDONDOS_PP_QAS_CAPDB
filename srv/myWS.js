const cds = require('@sap/cds');

module.exports = cds.service.impl(srv => {

    srv.on('CREATE', 'T_FAC_DET_INSERT', _insertT_FAC_DET);
    srv.on('CREATE', 'T_FAC_POS_INSERT', _insertT_FAC_POS);
    srv.on('CREATE', 'T_OC_DET_UPDATE', _updateT_OC_DET);

    async function _insertT_FAC_DET(req) {
        var ID = req.data.ID;
        var myResponse = '';
        var T_FAC_DET = {};

        if (req.data.T_FAC_DET != null) {
            T_FAC_DET = req.data.T_FAC_DET;
        }
        
        const tx = cds.tx(req);

        const insertDetailsResult = await tx.run(
            INSERT.into('T_FAC_DET',
                T_FAC_DET
            )
        );

        console.log(insertDetailsResult);

        // cds.tx(req).commit();

        return req.reply({ ID: ID, T_FAC_DET: T_FAC_DET, myResponse })
    }

    async function _insertT_FAC_POS(req) {
        var ID = req.data.ID;
        var myResponse = '';
        var T_FAC_POS = {};

        if (req.data.T_FAC_POS != null) {
            T_FAC_POS = req.data.T_FAC_POS;
        }

        const tx = cds.tx(req);

        const insertDetailsResult = await tx.run(
            INSERT.into('T_FAC_POS',
                T_FAC_POS
            )
        );

        console.log(insertDetailsResult);

        //cds.tx(req).commit();

        return req.reply({ ID: ID, T_FAC_POS: T_FAC_POS, myResponse })
    }

    async function _updateT_OC_DET(req) {
        var ID = req.data.ID;
        var myResponse = '';
        var T_OC_DET = {};

        if (req.data.T_OC_DET != null) {
            T_OC_DET = req.data.T_OC_DET;
        }
        console.log(T_OC_DET);

        const tx = cds.tx(req);
  
        if ( T_OC_DET ) await Promise.all (T_OC_DET.map (c => 
            tx.update('T_OC_DET').with(c).where({
                DE_HOJA_ENTRADA       : c.DE_HOJA_ENTRADA,
                DE_NUMERO_ORDEN       : c.DE_NUMERO_ORDEN,
                DE_POS_DOC_MATERIAL   : c.DE_POS_DOC_MATERIAL,
                DE_DOC_MATERIAL       : c.DE_DOC_MATERIAL,
                EM_RUC                : c.EM_RUC,
                US_RUC                : c.US_RUC,
                DE_POSICION           : c.DE_POSICION
                })            
          ))

        //cds.tx(req).commit();

        return req.reply({ ID: ID, T_OC_DET: T_OC_DET, myResponse })
    }

});