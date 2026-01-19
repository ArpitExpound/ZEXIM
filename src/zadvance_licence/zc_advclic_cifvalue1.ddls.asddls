@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Advance Licence CIF Value'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED }
define view entity ZC_ADVCLIC_CIFVALUE1
  as select from ztt_advlic_item1 as ztt_advlic_item1
{

  key ztt_advlic_item1.headid,
      @Semantics.amount.currencyCode : 'impinr_curr'
      sum( ztt_advlic_item1.impinr_amount ) as impamt_inr,
      ztt_advlic_item1.impinr_curr

}
where
      ztt_advlic_item1.zcategory   =  'IMPORT'
  and ztt_advlic_item1.impinr_curr <> ''
group by
  ztt_advlic_item1.headid,
  ztt_advlic_item1.impinr_curr
