@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Availiable Quantity of Epcg '
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity zc_epcg_inv_avlb_usd
  as select from ztt_inv_epcg
{

  adv_no,
  @Semantics.quantity.unitOfMeasure: 'invunit'
  sum(invqty) as AVL_QTY,
  invunit
}
where
      invqty  is not initial
  and invunit is not initial 
group by
  adv_no,
  invunit
