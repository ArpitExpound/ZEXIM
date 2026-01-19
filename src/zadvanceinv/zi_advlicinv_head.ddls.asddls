@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection View head'
@Metadata.allowExtensions: true
define root view entity zi_advlicinv_head
  provider contract transactional_query
  as projection on ZR_ADVINV_HEAD
{

      @EndUserText.label: 'Billing Document'
  key BillingDocument,
      @EndUserText.label: 'Billing Document Item'
  key BillingDocumentItem,
      Headid,
      @EndUserText.label: 'Material Code'
      ProductCode,
      @EndUserText.label: 'Material'
      Product,
      @EndUserText.label: 'Billing Document Unit'
      BillingQuantityUnit,
      @EndUserText.label: 'Billing Document Quantity'
      @Semantics.quantity.unitOfMeasure : 'BillingQuantityUnit'
      BillingQuantity,
      @EndUserText.label: 'Billing Document Currency'
      BillingAmountCurrency,
      @EndUserText.label: 'Billing Document Amount In INR'
      @Semantics.amount.currencyCode : 'InvAmtINRCurrency'
      BillingAmountInr,
      @EndUserText.label: 'Billing Document Currency'
      InvAmtINRCurrency,
      @EndUserText.label: 'Billing Document Amount In FC'
      @Semantics.amount.currencyCode : 'BillingAmountCurrency'
      BillingAmount,
      @EndUserText.label: 'Status'
      Status,
      status02,
      @EndUserText.label: 'status02'
      @Semantics.imageUrl: true
      PicUrl,
      @EndUserText.label: 'Shipping BillNo'
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_BillingDocument', element: 'YY1_ShippingbillNo_BDH' } }]
      ShippingbillNo,
      

      /* Associations */
      _ADV_ITEM : redirected to composition child zi_inv_adc,
      _DDB      : redirected to composition child zi_inv_ddb,
      _EPCG     : redirected to composition child zi_inv_epcg,
      _RODTEP   : redirected to composition child zi_inv_rodtep,
      _COO      : redirected to composition child zi_inv_coo
}
