@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS View For Available Balance in COO'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZC_COO_AVABAL_V
  as select from ztt_coo
{
  adv_no,
  @Semantics.amount.currencyCode:'invcurr'
  sum( invamt ) as AVL_BALANCE,
  @Semantics.quantity.unitOfMeasure: 'invunit'
  sum(invqty) as avl_qty,
  invcurr,
  invunit
}
group by
  adv_no,
  invcurr,
  invunit
