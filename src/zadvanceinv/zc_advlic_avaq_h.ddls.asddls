@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Help View Availiable Amount'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZC_ADVLIC_AVAQ_H
  as select from ztt_inv_adv
{
  key adv_no,
      @Semantics.amount.currencyCode: 'advcurr'
      sum( advamt ) as amt,
      //      @Semantics.quantity.unitOfMeasure: 'advunit'
      //      sum( advqty ) as qty,
      advcurr
      //      advunit
}
where
      advamt  is not initial
  and advcurr is not initial
group by
  adv_no,
  advcurr
//  advunit
