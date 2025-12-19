using {cap.db as my} from '../db/dbCAP';

@path     : '/mydb'
@requires : 'authenticated-user'
service myDB {
    entity obtUser           as projection on my.obtUser;
    entity T_CEN             as projection on my.T_CEN;
    entity T_CON             as projection on my.T_CON;
    entity T_CON_DET         as projection on my.T_CON_DET;
    entity T_ING             as projection on my.T_ING;
    entity T_ING_DET         as projection on my.T_ING_DET;
    entity T_ORD             as projection on my.T_ORD;
    entity T_ORD_DET         as projection on my.T_ORD_DET;
    entity T_CTR_DET         as projection on my.T_CTR_DET;
    entity T_DOC             as projection on my.T_DOC;
    entity T_EMP             as projection on my.T_EMP;
    entity T_FAC             as projection on my.T_FAC;
    entity T_FAC_DET         as projection on my.T_FAC_DET;
    entity T_FAC_POS         as projection on my.T_FAC_POS;
    entity T_OC              as projection on my.T_OC;
    entity T_OC_DET          as projection on my.T_OC_DET;
    entity T_USER            as projection on my.T_USER;
    entity T_USUARIO_EMP     as projection on my.T_USUARIO_EMP;
    entity T_USUARIO_PRO     as projection on my.T_USUARIO_PRO;
    entity T_USUARIO_LOGIN   as projection on my.T_USUARIO_LOGIN;
    entity T_SERVICIOS       as projection on my.T_SERVICIOS;
    entity T_RESP_ORDEN      as projection on my.T_RESP_ORDEN;
    entity T_DETRACCION      as projection on my.T_DETRACCION;
    entity T_SERV_DETRACCION as projection on my.T_SERV_DETRACCION;
    entity T_MAT_DETRACCION  as projection on my.T_MAT_DETRACCION;
    entity T_ANUNCIOS  as projection on my.T_ANUNCIOS;
}
