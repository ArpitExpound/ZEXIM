@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS View For Available Balance in IGCR'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZC_IGCR_AVABAL_V
  as select from ztt_igcr_bond
{
  adv_no,
  @Semantics.amount.currencyCode : 'invcurr'
  sum(invamt) as AVL_BAL,
  @Semantics.quantity.unitOfMeasure: 'invunit'
  sum(invqty) as avl_qty,
  invcurr,
  invunit
}
group by
  adv_no,
  invcurr,
  invunit
