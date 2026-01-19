@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'EPCG Tagging Projection View'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define root view entity ZI_INVEPCG_SH
  as select from    zepcg_item
    inner join      zepcg_head           as _ADV_HEAD on zepcg_item.header_id = _ADV_HEAD.id
    left outer join ZC_EPCG_INV_AVABALV  as _AVLB     on _AVLB.adv_no = _ADV_HEAD.licence_no
    left outer join zc_epcg_inv_avlb_usd as _AVLBq    on _AVLBq.adv_no = _ADV_HEAD.licence_no


{
  key  _ADV_HEAD.id                   as Headid,
       _ADV_HEAD.id                   as Id,
       _ADV_HEAD.system_no            as SystemNo,
       _ADV_HEAD.file_no              as FileNo,
       _ADV_HEAD.licence_no           as Advno,
       zepcg_item.auto_number         as itemno,
       zepcg_item.itemid              as Itemid,
       zepcg_item.header_id           as HeaderId,
       zepcg_item.lineitmid           as Lineitmid,
       zepcg_item.type                as Zcategory,
       zepcg_item.matnr               as Matnr,
       zepcg_item.maktx               as Maktx,
       @Semantics.quantity.unitOfMeasure : 'ibaseunit'
       zepcg_item.quatity             as iquatity,
       zepcg_item.baseunit            as ibaseunit,
       zepcg_item.hsn_code            as HsnCode,
       @Semantics.amount.currencyCode : 'ImpinrCurr'
       zepcg_item.duty_saved          as ImpinrAmount,
       zepcg_item.duty_saved_curr     as ImpinrCurr,
       @Semantics.amount.currencyCode : 'ImpinrCurr'
       case when _AVLB.AVL_BAL is not initial then zepcg_item.duty_saved - _AVLB.AVL_BAL
       else zepcg_item.duty_saved end as AVL_BAL,
       @Semantics.quantity.unitOfMeasure : 'ibaseunit'
       case when _AVLBq.AVL_QTY is not initial then zepcg_item.quatity - _AVLBq.AVL_QTY
       else zepcg_item.quatity end    as avl_qty

}
where
  _ADV_HEAD.status <> 'Close'
//   and  zepcg_item.type = 'EXPORT'
