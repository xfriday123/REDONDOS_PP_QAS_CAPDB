namespace cap.ws;

entity T_FAC_DET_AUX {
    key ID_FACTURA  : String(40);
    key POS_FACTURA : String(10);
    key US_RUC      : String(11);
    key EM_RUC      : String(11);
        CANTIDAD    : String(20);
        CODIGO      : String(50);
        DESCRIPCION : String(100);
        PRECIO_NETO : String(25);
        PRE_UNI     : String(25);
        PRE_VENTA   : String(25);
        UND_MED     : String(3);
        T_FAC_DET_INSERT : Association to T_FAC_DET_INSERT;
}

entity T_FAC_DET_INSERT {
    key ID             : Integer;
   T_FAC_DET : Composition of many T_FAC_DET_AUX
                            on T_FAC_DET.T_FAC_DET_INSERT = $self;
    myResponse : String;
}

entity T_FAC_POS_AUX {
    key DE_DOC_MATERIAL     : String(10);
    key DE_HOJA_ENTRADA     : String(10);
    key EM_RUC              : String(11);
    key OC_NUMERO_ORDEN     : String(10);
    key ID_FACTURA          : String(40);
    key POS_FACTURA         : String(10);
    key US_RUC              : String(11);
    key DE_POSICION         : String(4);
    key DE_POS_DOC_MATERIAL : String(4);
        CANTIDAD            : String(20);
        CODIGO              : String(30);
        DESCRIPCION         : String(100);
        FEC_VALE            : String(10);
        GUIA_REMISION       : String(16);
        PRECIO_ING          : String(25);
        PRE_UNI             : String(25);
        PRE_VENTA           : String(25);
        UND_MED             : String(3);
        VALE                : String(20);
        VALE_NUM            : String(50);
        T_FAC_POS_INSERT : Association to T_FAC_POS_INSERT;
}

entity T_FAC_POS_INSERT {
    key ID             : Integer;
   T_FAC_POS : Composition of many T_FAC_POS_AUX
                            on T_FAC_POS.T_FAC_POS_INSERT = $self;
    myResponse : String;
}

entity T_OC_DET_AUX {
    key DE_HOJA_ENTRADA        : String(10);
    key DE_NUMERO_ORDEN        : String(10);
    key DE_POS_DOC_MATERIAL    : String(4);
    key DE_DOC_MATERIAL        : String(10);
    key EM_RUC                 : String(16);
    key US_RUC                 : String(16);
    key DE_POSICION            : String(5);
        DE_FLAC                : String(1);
        T_OC_DET_UPDATE : Association to T_OC_DET_UPDATE;
}

entity T_OC_DET_UPDATE {
    key ID             : Integer;
   T_OC_DET : Composition of many T_OC_DET_AUX
                            on T_OC_DET.T_OC_DET_UPDATE = $self;
    myResponse : String;
}
