@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Value Of FOB For Adv License'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZC_ADVCLIC_FOBVALUE
  as select from ztt_advlic_item as ztt_advlic_item
{

  key ztt_advlic_item.headid,
      @Semantics.amount.currencyCode : 'impinr_curr'
      sum( ztt_advlic_item.impinr_amount ) as impamt_inr,
      ztt_advlic_item.impinr_curr

      //      @Semantics.amount.currencyCode : 'imp_curr'
      //      sum( ztt_advlic_item.imp_amount )    as impamt_usd,
      //      ztt_advlic_item.imp_curr

}
where
  ztt_advlic_item.zcategory = 'EXPORT'
  and ztt_advlic_item.impinr_curr <> ' ' 
group by
  ztt_advlic_item.headid,
  ztt_advlic_item.impinr_curr

