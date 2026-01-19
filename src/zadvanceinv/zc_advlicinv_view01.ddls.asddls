@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Advance License Tagging Projection View'
@AbapCatalog.sqlViewName: 'ZC_ADVINV_VIEW01'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view ZC_ADVLICINV_VIEW01
  as select from ZC_ADVLICINV_VIEW
{
  key BillingDocument,
  key BillingDocumentItem,
      BillingQuantityUnit,
      ProductCode,
      Product,
      @Semantics.quantity.unitOfMeasure : 'BillingQuantityUnit'
      @DefaultAggregation: #SUM
      BillingQuantity,
      BillingDate,
      BillingAmountCurrency,
      @Semantics.amount.currencyCode: 'BillingAmountCurrency'
      @DefaultAggregation: #SUM
      BillingAmount,
      @Semantics.amount.currencyCode: 'BillingAmountCurrency'
      currency_conversion(
      amount             => BillingAmount,
      source_currency    => BillingAmountCurrency, //cast('USD'as abap.cuky),
      target_currency    => cast('INR' as abap.cuky),
      exchange_rate_date => BillingDate ) as BillingAmountInr,
      Status,
      status1, //to update image
      'True'                              as status02,
      //      case
      //      when ( status02 = 'Submitted' ) then 'Submitted'
      //      when ( status02 = 'Pending' )   then 'Pending'
      //      when ( status02 = 'Updated' )   then 'Updated' else '' end as status,
      InvAmtINRCurrency,
      ShippingbillNo

}
where
  (
       DistributionChannel = '20'
    or DistributionChannel = '30'
  )
// and(
//      status1             = 'Updated'
//   or status1             = 'Pending'
//   or status1             = 'Submitted'
// )
//where _tagging.invoice_no != ZC_ADVLICINV_VIEW.BillingDocument
