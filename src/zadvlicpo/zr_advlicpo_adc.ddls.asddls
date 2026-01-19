@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Root View Adv. License'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZR_ADVLICPO_ADC
  as select from ztt_advpo_adc
  association to parent ZR_ADVLICPO_HEAD as _ADV_HEAD on  $projection.purchaseorder = _ADV_HEAD.PurchaseOrder
                                                      and $projection.purchaseorderitem = _ADV_HEAD.PurchaseOrderItem
{
  key itemid  as Itemid,
  key purchaseorder as purchaseorder,
  key purchaseorderitem,
      material2 AS material2,
      headid  as Headid,
      invunit as Invunit,
      @Semantics.quantity.unitOfMeasure : 'invunit'
      invqty  as Invqty,
      invcurr as Invcurr,
      @Semantics.amount.currencyCode : 'invcurr'
      invamt  as Invamt,
      adv_no  as AdvNo,
      advunit as Advunit,
      @Semantics.quantity.unitOfMeasure : 'advunit'
      advqty  as Advqty,
      advcurr as Advcurr,
      @Semantics.amount.currencyCode : 'advcurr'
      advamt  as Advamt,
      advcurr_usd as Advcurr_usd,
      @Semantics.amount.currencyCode : 'advcurr_usd'      
      advamt_usd as advamt_usd,
      
      _ADV_HEAD
}
