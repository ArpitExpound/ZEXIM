@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS View For Available Balance in ADVLIC'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZC_ADVLC_AVABAL_V
  as select from ztt_advpo_adc
{
  adv_no,
  @Semantics.amount.currencyCode : 'invcurr'
  sum( invamt ) as AVAL_BALANCE,
  @Semantics.quantity.unitOfMeasure: 'invunit'
  sum( invqty ) as avl_qty,
  invcurr,
  invunit
}
where
     ( invamt  is not initial
  and invcurr is not initial ) and ( invqty is not initial and invunit is not initial )
  
group by
  adv_no,
  invcurr,
  invunit
