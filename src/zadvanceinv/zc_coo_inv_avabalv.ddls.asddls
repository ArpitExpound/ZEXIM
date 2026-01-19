@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS View For Available Balance in COO'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZC_COO_INV_AVABALV
  as select from ztt_inv_coo
{
  adv_no,
  @Semantics.amount.currencyCode: 'invcurr'
  sum(invamt) as AVL_BAL,
  invcurr,
  @Semantics.quantity.unitOfMeasure: 'invunit'
  sum(invqty) as AVL_QTY,
  invunit

}
group by
  adv_no,
  invcurr,
  invunit
