@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Help view for availaible Quantity'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZC_ADVLIC_AVLQU
  as select from ztt_inv_adv
{
  key adv_no,
      @Semantics.quantity.unitOfMeasure: 'advunit'
      sum( advqty ) as qty,
      advunit
}
where
      advqty  is not initial
  and advunit is not initial
group by
  adv_no,
  advunit
