@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'IGCR Bond View'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity zr_igcr_bond
  as select from ztt_igcr_bond
  association to parent ZR_ADVLICPO_HEAD as _ADV_HEAD on  $projection.purchaseorder     = _ADV_HEAD.PurchaseOrder
                                                      and $projection.purchaseorderitem = _ADV_HEAD.PurchaseOrderItem
{
  key itemid        as Itemid,
  key purchaseorder as purchaseorder,
  key purchaseorderitem,
      headid        as Headid,
      invunit       as Invunit,
      product       as MATERIAL,
      @Semantics.quantity.unitOfMeasure : 'invunit'
      invqty        as Invqty,
      invcurr       as Invcurr,
      @Semantics.amount.currencyCode : 'invcurr'
      invamt        as Invamt,
      adv_no        as AdvNo,
      advunit       as Advunit,
      @Semantics.quantity.unitOfMeasure : 'advunit'
      advqty        as Advqty,
      advcurr       as Advcurr,
      @Semantics.amount.currencyCode : 'advcurr'
      advamt        as Advamt,

      _ADV_HEAD
}
