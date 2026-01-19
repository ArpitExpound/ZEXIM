@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Advance License Head View'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define root view entity ZI_ADVLIC_SH
  as select from    ztt_advlic_item1 //ztt_advlic_item
    inner join      ztt_advlic_head1  as _ADV_HEAD on ztt_advlic_item1.headid = _ADV_HEAD.headid
  //     and ztt_advlic_item.zcategory = _ADV_HEAD.zcategory
    left outer join ZC_ADVLIC_AVAQ_H as _avl      on _avl.adv_no = _ADV_HEAD.adv_no
    left outer join ZC_ADVLIC_AVLQU as _avlq      on _avlq.adv_no = _ADV_HEAD.adv_no    
{

  key   _ADV_HEAD.headid                       as Headid,
  key   ztt_advlic_item1.itemid                 as Itemid,
        ztt_advlic_item1.zcategory              as Zcategory,
        _ADV_HEAD.system_no                    as SystemNo,
        _ADV_HEAD.file_no                      as FileNo,
        _ADV_HEAD.adv_no                       as AdvNo,
        ztt_advlic_item1.impitem                as Impitem,
        //        ztt_advlic_item.zcategory        as Zcategory,
        ztt_advlic_item1.matnr                  as Matnr,
        ztt_advlic_item1.impitem_licno          as ImpitemLicno,
        @Semantics.quantity.unitOfMeasure : 'Ibaseunit'
        ztt_advlic_item1.iquatity               as Iquatity,
        ztt_advlic_item1.ibaseunit              as Ibaseunit,
        ztt_advlic_item1.ihns_code              as IhnsCode,
        ztt_advlic_item1.ihns_desc              as IhnsDesc,
        ztt_advlic_item1.imp_curr               as ImpCurr,
        @Semantics.amount.currencyCode : 'ImpCurr'
        ztt_advlic_item1.imp_amount             as ImpAmount,
        ztt_advlic_item1.impinr_curr            as ImpinrCurr,
        @Semantics.amount.currencyCode : 'ImpinrCurr'
        ztt_advlic_item1.impinr_amount          as ImpinrAmount,
        _ADV_HEAD.status, // added by tm on 24/02/2025
        @Semantics.amount.currencyCode : 'ImpinrCurr'

        case when _avl.amt is not initial then ( ztt_advlic_item1.impinr_amount - _avl.amt )
        else ztt_advlic_item1.impinr_amount end as avai_amt,

        @Semantics.quantity.unitOfMeasure : 'ibaseunit'
        case when _avlq.qty is not initial then ( ztt_advlic_item1.iquatity - _avlq.qty )
        else ztt_advlic_item1.iquatity end      as avai_qty,

        @Semantics.quantity.unitOfMeasure: 'QUNIT'
        ztt_advlic_item1.iquatity               as QUANTITY,
        ztt_advlic_item1.ibaseunit              as QUNIT

}
where
  _ADV_HEAD.status <> 'Close' // added by tm on 24/02/2025

//where
/*  (
        _ADV_HEAD.zcategory = 'EXPORT'
    and _ADV_HEAD.adv_no    is not initial
  )
*/
