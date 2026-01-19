@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS View For Available Balance in EPCG'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZC_EPCG_AVABAL_V
  as select from ztt_epcg as _epcg
{

  key   _epcg.adv_no,
        @Semantics.amount.currencyCode : 'invcurr'
        sum( _epcg.invamt ) as avl_balance,
        @Semantics.quantity.unitOfMeasure: 'invunit'
        sum( _epcg.invqty ) as avl_qty,
        _epcg.invcurr,
        _epcg.invunit

}
group by
  _epcg.adv_no,
  _epcg.invcurr,
  _epcg.invunit
//  _epcg.invamt
