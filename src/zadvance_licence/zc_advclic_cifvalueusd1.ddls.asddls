@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Advance Licence CIF Value USD'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}

define view entity ZC_ADVCLIC_CIFVALUEUSD1
  as select from ztt_advlic_item1 as ztt_advlic_item1
{

  key ztt_advlic_item1.headid,
      @Semantics.amount.currencyCode : 'imp_curr'
      sum( ztt_advlic_item1.imp_amount ) as impamt_usd,
      ztt_advlic_item1.imp_curr

}
where
      ztt_advlic_item1.zcategory =  'IMPORT'
  and ztt_advlic_item1.imp_curr  <> ''
group by
  ztt_advlic_item1.headid,
  ztt_advlic_item1.imp_curr
