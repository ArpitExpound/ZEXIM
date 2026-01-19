@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Value Of CIF And FOB'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZC_EPCG_VALUES
  as select from zepcg_item as zepcg_item
{
  key zepcg_item.header_id,
      @Semantics.amount.currencyCode : 'duty_saved_curr'
      sum( zepcg_item.duty_saved ) as CifValue,
      zepcg_item.duty_saved_curr
}
where
  zepcg_item.type = 'Import'
group by
  zepcg_item.header_id,
  zepcg_item.duty_saved_curr
