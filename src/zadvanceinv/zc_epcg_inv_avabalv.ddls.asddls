@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS View For Available Balance in EPCG'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZC_EPCG_INV_AVABALV
  as select from ztt_inv_epcg
{
  adv_no,
  @Semantics.amount.currencyCode: 'advcurr'
  ////  sum(invamt) as AVL_BAL,
  sum(advamt) as AVL_BAL,
  //  @Semantics.quantity.unitOfMeasure: 'invunit'
  //  sum(invqty) as AVL_QTY,
  //////  invcurr
  advcurr
  //  invunit
}
//where
//      invamt  is not initial
//  and invcurr is not initial
where
      advamt  is not initial
  and advcurr is not initial

group by
  adv_no,
  advcurr
////  invcurr
//  invunit
