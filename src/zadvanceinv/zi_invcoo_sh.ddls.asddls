@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Advance License Head View'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define root view entity ZI_INVCOO_SH
  as select from    zcoo_fta_item
    inner join      zcoo_fta_head      as _ADV_HEAD on zcoo_fta_item.header_id = _ADV_HEAD.id
    left outer join ZC_COO_INV_AVABALV as _AVLB     on _AVLB.adv_no = _ADV_HEAD.fta_cer_no
  //     and ztt_advlic_item.zcategory = _ADV_HEAD.zcategory

{

  key  _ADV_HEAD.id                     as Headid,
       _ADV_HEAD. fta_cer_no            as fta_cer_no,
       zcoo_fta_item.type               as ZCategory,
       _ADV_HEAD.system_no              as SystemNo,
       zcoo_fta_item.itemid             as Itemid,
       zcoo_fta_item.header_id          as HeaderId,
       zcoo_fta_item.product            as Matnr,
       zcoo_fta_item.baseunit           as ibaseunit,
       @Semantics.quantity.unitOfMeasure : 'ibaseunit'
       zcoo_fta_item.quantity           as iquatity,
       _ADV_HEAD.status, // Added byb tm on 24/02/2025,
       @Semantics.amount.currencyCode: 'duty_save_curr'
       _ADV_HEAD.duty_save_inr,
       _ADV_HEAD.duty_save_curr,
       @Semantics.amount.currencyCode: 'duty_save_curr'
       case when _AVLB.AVL_BAL is not initial then _ADV_HEAD.duty_save_inr - _AVLB.AVL_BAL
       else _ADV_HEAD.duty_save_inr end as AVL_BAL,
       @Semantics.quantity.unitOfMeasure : 'ibaseunit'
       case when _AVLB.AVL_QTY is not initial then zcoo_fta_item.quantity - _AVLB.AVL_QTY
       else zcoo_fta_item.quantity end  as AVL_QTY

}

where
  _ADV_HEAD.status <> 'Close' //Added by tm on 24/02/2025

//where
/*  (
        _ADV_HEAD.zcategory = 'EXPORT'
    and _ADV_HEAD.adv_no    is not initial
  )
*/
