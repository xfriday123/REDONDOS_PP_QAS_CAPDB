namespace cap.db;

entity obtUser {
    key ID             : Integer;
        Resp           : String;
        nombreCompleto : String;
}

entity T_CEN {
    key RUC_EM : String(11);
        DES_EM : String(50);
        SOC_EM : String(4);
}

entity T_ANUNCIOS {//
    key FILE_IMG_NOMBRE: String(250);
        FILE_IMG_BINARIO: LargeString;
        FILE_IMG_TIPO: String(30);
        FILE_IMG_URL: String(250);
        ESTADO: String(1);
}

entity T_CON {
    key US_RUC : String(11);
    key WERKS  : String(4);
    key BUDATI : String(10);
    key EM_RUC : String(11);
    key BUDATF : String(10);
        BUKRS  : String(4);
        BWAER  : String(5);
        ESTADO : String(1);
        LIFNR  : String(10);
        WRBTR  : String(16);
}

entity T_CON_DET {
    key ZEILE  : String(4);
    key WERKS  : String(4);
    key MBLNR  : String(10);
    key EM_RUC : String(11);
    key MJAHR  : String(4);
    key US_RUC : String(11);
        BLDAT  : String(10);
        BSTME  : String(3);
        BSTMG  : String(17);
        BUDATF : String(10);
        BUDATI : String(10);
        BWAER  : String(5);
        ESTADO : String(1);
        FLAC   : String(1);
        MAKTX  : String(40);
        MATNR  : String(40);
        MFRPN  : String(40);
        NAME1  : String(45);
        NETPR  : String(16);
        SHKZG  : String(1);
        TIPO   : String(1);
        WRBTR  : String(16);
}

entity T_ING {
    key EM_RUC         : String(16);
    key HOJA_ENTRADA   : String(10);
    key DOC_MATERIAL   : String(10);
    key US_RUC         : String(16);
        AZO            : String(4);
        BUKRS          : String(4);
        CENTROS        : String(4);
        COMPRADORS     : String(18);
        DIRECCION      : String(100);
        DOC_PROVEEDOR  : String(16);
        FEC_RECEPCION  : String(10);
        GUIA_REMISION  : String(25);
        LIFNR          : String(10);
        NROSOLICITU    : String(30);
        NRO_CONTRATO   : String(30);
        NUMERO_ORDEN   : String(10);
        POSICION_ORDEN : String(5);
        SOLICITUDS     : String(10);
        TIPO           : String(1);
        USUARIO        : String(25);
}

entity T_ING_DET {
    key DE_NUM_LINEA           : String(10);
    key DE_HOJA_ENTRADA        : String(10);
    key DE_POS_DOC_MATERIAL    : String(4);
    key DE_DOC_MATERIAL        : String(10);
    key EM_RUC                 : String(16);
    key US_RUC                 : String(16);
        ALMACEN                : String(4);
        CENTROS                : String(4);
        CENTROV                : String(4);
        COMPRADORS             : String(18);
        COMPRADORV             : String(12);
        DE_ANO                 : String(4);
        DE_CANTIDAD            : String(17);
        DE_CANTIDAD_A_FACTURAR : String(17);
        DE_COD_EMPRESA         : String(4);
        DE_CONDICION           : String(1);
        DE_DESCRIPCION         : String(40);
        DE_DIRECCION           : String(100);
        DE_ESTADO              : String(12);
        DE_FACTURA             : String(17);
        DE_FEC_ACEPTACION      : String(10);
        DE_FEC_CONTABILIZACION : String(10);
        DE_FEC_REGISTRO        : String(10);
        DE_FLAC                : String(1);
        DE_GUIA_REMISION       : String(25);
        DE_IGV                 : String(14);
        DE_LIBERADO            : String(1);
        DE_MONEDA              : String(5);
        DE_NUMERO_ORDEN        : String(10);
        DE_NUM_ACEPTACION      : String(16);
        DE_NUM_ARTICULO        : String(5);
        DE_NUM_DOC_SAP         : String(10);
        DE_NUM_FACTURA         : String(16);
        DE_NUM_MATERIAL        : String(18);
        DE_NUM_SERVICIO        : String(18);
        DE_PEDIDO              : String(17);
        DE_POSICION            : String(5);
        DE_PRECIO              : String(14);
        DE_SITUACION1          : String(12);
        DE_SITUACION2          : String(12);
        DE_SUBTOTAL            : String(16);
        DE_TIPO                : String(1);
        DE_TOTAL               : String(16);
        DE_UND_MEDIDA          : String(3);
        DOC_PROVEEDOR          : String(16);
        LOTE                   : String(10);
        NON_CENTRO             : String(30);
        NOTA_RECEPCION         : String(50);
        NROSOLICITU            : String(10);
        NRO_CONTRATO           : String(30);
        RECEPTOR               : String(12);
        REFERENCIA             : String(25);
        SOLICITUDS             : String(10);
        UBICACION              : String(10);
        USUARIO                : String(12);

}

entity T_ORD {
    key EM_RUC          : String(16);
    key OC_NUMERO_ORDEN : String(10);
    key US_RUC          : String(16);
        EM_DIRECCION    : String(100);
        EM_NOMBRE       : String(50);
        EM_TELEFONO     : String(20);
        OC_ACEPTADO     : String(50);
        OC_COD_ACEP     : String(12);
        OC_COD_ELAB     : String(12);
        OC_COND_PAGO    : String(30);
        OC_ELABORADO    : String(50);
        OC_FECHA        : String(10);
        OC_INCOTERM     : String(50);
        OC_LUGAR_INCOT  : String(100);
        OC_LUG_ENTREGA  : String(100);
        OC_MAIL_ELAB    : String(100);
        OC_MONEDA       : String(5);
        OC_TASA_IGV     : String(17);
        OC_TELE_ELAB    : String(100);
        OC_VALOR_IGV    : String(17);
        OC_VALOR_NETO   : String(17);
        OC_VALOR_TOTAL  : String(17);
        US_DIRECCION    : String(100);
        US_NOMBRE       : String(50);
}

entity T_ORD_DET {
    key DE_POSICION_ORDEN  : String(5);
    key EM_RUC             : String(16);
    key OC_NUMERO_ORDEN    : String(10);
    key US_RUC             : String(16);
    key DE_NUM_LINEA       : String(10);
        DE_ALMACEN         : String(4);
        DE_CANTIDAD        : String(17);
        DE_CODIGO          : String(18);
        DE_DESCRIPCION     : String(40);
        DE_FEC_ENTREGA     : String(10);
        DE_NRO_SOLPED      : String(10);
        DE_PRECIO_TOTAL    : String(17);
        DE_PRECIO_UNITARIO : String(17);
        DE_UNIDAD_MEDIDA   : String(3);
}

entity T_CTR_DET {
    key GJAHR     : String(4);
    key EM_RUC    : String(16);
    key BELNR     : String(10);
    key US_RUC    : String(16);
        BLDAT     : String(10);
        CPUDT     : String(10);
        CPUTM     : String(8);
        ESTADO    : String(1);
        FLAC      : String(1);
        GSBER     : String(4);
        NAME1     : String(30);
        RMWWR     : String(13);
        TIPO      : String(1);
        TOTAL_IGV : String(13);
        WAERS     : String(5);
}

entity T_DOC {
    key POS_DOCUMENTO : String(10);
    key EM_RUC        : String(11);
    key ID_FACTURA    : String(40);
    key US_RUC        : String(11);
        FECHA_ADJ     : String(10);
        FECHA_DOC     : String(10);
        FORMATO       : String(10);
        HORA_ADJ      : String(10);
        HORA_DOC      : String(10);
        NOMBRE_DOC    : String(100);
        TAMANO        : String(10);
        USUARIO       : String(25);

}

entity T_EMP {
    key RUC_EM  : String(11);
    key COD_CEN : String(4);
        DES_CEN : String(50);
}

entity T_FAC {
    key ID_FACTURA           : String(40);
    key EM_RUC               : String(11);
    key US_RUC               : String(11);
        BANCO                : String(50);
        CODIGO_CONCENTRACION : String(25);
        CONDICION_PAGO       : String(50);
        DIRECCION            : String(250);
        ESTADO               : String(1);
        FC_FEC_EMISION       : String(10);
        FC_FEC_REGISTRO      : String(10);
        FC_HORA_REGISTRO     : String(8);
        FC_USER_REGISTRO     : String(30);
        FEC_BASE             : String(10);
        FEC_CONTABILIZACION  : String(10);
        FEC_JOB              : String(10);
        FEC_PAGO             : String(10);
        FEC_TEN              : String(10);
        FEC_VENCIMIENTO      : String(10);
        GLOSA                : String(100);
        MONEDA               : String(3);
        NOM_COMERCIAL        : String(50);
        NOM_DEM_RAZ          : String(50);
        NOM_DEM_RAZ_ADQ      : String(50);
        RUC_ADQ              : String(11);
        TASA_IGV             : String(3);
        TEXTO_CAB_DOCUMENTO  : String(50);
        TIPO_CARGA           : String(1);
        TIPO_DOC             : String(2);
        TIPO_OPERACION       : String(25);
        TOTAL_DESC           : String(11);
        TOTAL_IGV            : String(11);
        TOTAL_IMP            : String(11);
        UBL                  : String(10);
        USER_CONT            : String(25);
        FEC_CONT             : String(10);   
        HORA_CONT            : String(10);
}

entity T_FAC_DET {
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
}

entity T_FAC_POS {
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
        GUIA_REMISION       : String(25);
        PRECIO_ING          : String(25);
        PRE_UNI             : String(25);
        PRE_VENTA           : String(25);
        UND_MED             : String(3);
        VALE                : String(20);
        VALE_NUM            : String(50);
}

entity T_OC {
    key OC_NUMERO_ORDEN  : String(10);
    key US_RUC           : String(11);
    key EM_RUC           : String(11);
        OC_ESTADO        : String(12);
        OC_FECHA_EMISION : String(10);
        OC_IGV           : String(12);
        OC_IMPORTE_TOTAL : String(12);
        OC_MONEDA        : String(3);
        OC_RUC           : String(50);
        OC_SITUACION     : String(10);
}

entity T_OC_DET {
    key DE_HOJA_ENTRADA        : String(10);
    key DE_NUMERO_ORDEN        : String(10);
    key DE_POS_DOC_MATERIAL    : String(4);
    key DE_DOC_MATERIAL        : String(10);
    key EM_RUC                 : String(16);
    key US_RUC                 : String(16);
    key DE_POSICION            : String(5);
        ALMACEN                : String(4);
        CENTROS                : String(4);
        CENTROV                : String(4);
        COMPRADORS             : String(18);
        COMPRADORV             : String(12);
        DE_ANO                 : String(4);
        DE_CANTIDAD            : String(17);
        DE_CANTIDAD_A_FACTURAR : String(17);
        DE_COD_EMPRESA         : String(4);
        DE_CONDICION           : String(1);
        DE_DESCRIPCION         : String(40);
        DE_DIRECCION           : String(100);
        DE_ESTADO              : String(12);
        DE_FACTURA             : String(17);
        DE_FEC_ACEPTACION      : String(10);
        DE_FEC_CONTABILIZACION : String(10);
        DE_FEC_REGISTRO        : String(10);
        DE_FLAC                : String(1);
        DE_GUIA_REMISION       : String(25);
        DE_IGV                 : String(14);
        DE_LIBERADO            : String(1);
        DE_MONEDA              : String(5);
        DE_NUM_ACEPTACION      : String(16);
        DE_NUM_ARTICULO        : String(5);
        DE_NUM_DOC_SAP         : String(10);
        DE_NUM_FACTURA         : String(16);
        DE_NUM_MATERIAL        : String(18);
        DE_NUM_SERVICIO        : String(18);
        DE_PEDIDO              : String(17);
        DE_PRECIO              : String(14);
        DE_SITUACION1          : String(12);
        DE_SITUACION2          : String(12);
        DE_SUBTOTAL            : String(16);
        DE_TIPO                : String(1);
        DE_TOTAL               : String(16);
        DE_UND_MEDIDA          : String(3);
        DOC_PROVEEDOR          : String(16);
        LOTE                   : String(10);
        NON_CENTRO             : String(30);
        NOTA_RECEPCION         : String(50);
        NROSOLICITU            : String(10);
        NRO_CONTRATO           : String(30);
        RECEPTOR               : String(12);
        REFERENCIA             : String(25);
        SOLICITUDS             : String(10);
        UBICACION              : String(10);
        USUARIO                : String(12);
}

entity T_USER {
    key US_USUARIO     : String(30);
        AUTORIZACION   : String(5);
        EMAIL          : String(50);
        ESTADO         : String(1);
        ESTADOG        : String(1);
        LIFNR          : String(16);
        MONTO_MAXIMO   : String(10);
        NOM_USUARIO    : String(100);
        SEC_1          : String(1);
        SEC_2          : String(1);
        SEC_3          : String(1);
        SEC_4          : String(1);
        SEC_5          : String(1);
        SEC_6          : String(1);
        SEC_7          : String(1);
        SEC_8          : String(1);
        TIPO_CARGA     : String(1);
        TOLERANCIA     : String(3);
        US_CONTRASENA  : String(30);
        US_CONTRASENA2 : String(50);
}

entity T_USUARIO_EMP {
    key RUC_USER    : String(11);
    key RUC_EMP     : String(11);
        DESCRIPCION : String(100);
}

entity T_USUARIO_PRO {
    key RUC_USER    : String(11);
    key RUC_EMP     : String(11);
        DESCRIPCION : String(100);
}

entity T_USUARIO_LOGIN {
    key RUC      : String(11);
        SECCION1 : String(1);
        SECCION2 : String(1);
        SECCION3 : String(1);
        SECCION4 : String(1);
        SECCION5 : String(1);
        TIPO     : String(5);
}

entity T_SERVICIOS {
    key SERVICIO : String(100);
        CAMPO1   : String(100);
        CAMPO2   : String(100);
        CAMPO3   : String(100);
        ESTADO   : String(1);
        FLAG1    : String(1);
        FLAG2    : String(1);
        FLAG3    : String(1);
}

entity T_RESP_ORDEN {
    key EM_RUC          : String(11);
    key OC_NUMERO_ORDEN : String(10);
    key US_RUC          : String(11);
        CHAR_1          : String(50);
        CHAR_2          : String(50);
        CORREO          : String(50);
        ESTADO          : String(1);
        FECHA_REGISTRO  : String(10);
        FLAG_1          : String(1);
        FLAG_2          : String(1);
        HORA_REGISTRO   : String(8);
        NAME            : String(50);
        TELEFONO        : String(50);
        USER            : String(10);
}

entity T_DETRACCION {
    key NUMTP     : String(2);
        CHAR1     : String(200);
        CHAR2     : String(200);
        FLAG1     : String(1);
        FLAG2     : String(1);
        NTBEZ     : String(200);
        PRIORIDAD : String(5);
}

entity T_SERV_DETRACCION {
    key DE_NUM_SERVICIO : String(18);
        CHAR1           : String(200);
        CHAR2           : String(200);
        DE_DESCRIPCION  : String(200);
        FLAG1           : String(1);
        FLAG2           : String(1);
        NUMTP           : String(2);
}

entity T_MAT_DETRACCION {
    key DE_NUM_MATERIAL : String(18);
        CHAR1           : String(200);
        CHAR2           : String(200);
        DE_DESCRIPCION  : String(200);
        FLAG1           : String(1);
        FLAG2           : String(1);
        NUMTP           : String(2);
}
