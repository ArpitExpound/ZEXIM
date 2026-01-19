@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Root View for Advlic Invoice'
@Metadata.ignorePropagatedAnnotations: true

/*+[hideWarning] { "IDS" : [ "CARDINALITY_CHECK" ]  } */
define root view entity ZR_ADVINV_HEAD
  as select from ZC_ADVLICINV_VIEW01 as ZC_ADVLICINV_VIEW
  composition [0..*] of ZR_INV_ADC      as _ADV_ITEM
  composition [0..*] of ZR_INV_DDB      as _DDB
  composition [0..*] of ZR_INV_EPCG     as _EPCG
  composition [0..*] of ZR_INV_RODTEP   as _RODTEP
  composition [0..*] of ZR_INV_COO      as _COO
  association [0..1] to ZC_IMAGE_VIEW   as _Image   on  $projection.Status = _Image.Text
  association [0..1] to ztt_advinv_head as _Billing on  $projection.BillingDocument     = _Billing.invoice_no
                                                    and $projection.BillingDocumentItem = _Billing.invoice_item
  //  association [0..1] to ZC_IMAGE_VIEW   as _Image   on  $projection.Status = _Image.Text

{

  key ZC_ADVLICINV_VIEW.BillingDocument,
  key ZC_ADVLICINV_VIEW.BillingDocumentItem,
      _Billing.headid as Headid,
      ZC_ADVLICINV_VIEW.Product,
      ZC_ADVLICINV_VIEW.ProductCode,
      ZC_ADVLICINV_VIEW.BillingQuantityUnit,
      @Semantics.quantity.unitOfMeasure: 'BillingQuantityUnit'
      ZC_ADVLICINV_VIEW.BillingQuantity,
      ZC_ADVLICINV_VIEW.BillingAmountCurrency,
      @Semantics.amount.currencyCode: 'BillingAmountCurrency'
      ZC_ADVLICINV_VIEW.BillingAmount,
      @Semantics.amount.currencyCode: 'InvAmtINRCurrency'
      ZC_ADVLICINV_VIEW.BillingAmountInr,
      ZC_ADVLICINV_VIEW.Status,
      //      ZC_ADVLICINV_VIEW.status1,
      ZC_ADVLICINV_VIEW.InvAmtINRCurrency,
      //      _Image.PicUrl,

      ZC_ADVLICINV_VIEW.status02,
      ZC_ADVLICINV_VIEW.ShippingbillNo,

      _Image.PicUrl,

      _ADV_ITEM,
      _Billing,
      _DDB,
      _EPCG,
      _Image,
      _RODTEP,
      _COO



}
