using {cap.ws as my} from '../db/wsCAP';

@path     : '/myws'
@requires : 'authenticated-user'
service myWS {
    entity T_FAC_DET_INSERT as projection on my.T_FAC_DET_INSERT;
    entity T_FAC_POS_INSERT as projection on my.T_FAC_POS_INSERT;
    entity T_OC_DET_UPDATE  as projection on my.T_OC_DET_UPDATE;
}
