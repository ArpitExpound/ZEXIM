@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Basic View'
@Metadata.ignorePropagatedAnnotations: true
@AbapCatalog.sqlViewName: 'ZC_ADVINV_VIEW'
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}

/*+[hideWarning] { "IDS" : [ "CARDINALITY_CHECK" ]  } */
define view ZC_ADVLICINV_VIEW
  as select from I_BillingDocumentItem as _invitem
  association [0..1] to I_BillingDocument   as _inv    on  $projection.BillingDocument = _inv.BillingDocument
  association [0..1] to ztt_advinv_head     as _Head   on  $projection.BillingDocument     = _Head.invoice_no
                                                       and $projection.BillingDocumentItem = _Head.invoice_item
  association [0..1] to ztt_inv_adv         as _adc    on  $projection.BillingDocument     = _adc.invoice_no
                                                       and $projection.BillingDocumentItem = _adc.invoice_item
  association [0..1] to ztt_inv_coo         as _coo    on  $projection.BillingDocument     = _coo.invoice_no
                                                       and $projection.BillingDocumentItem = _coo.invoice_item
  association [0..1] to ztt_inv_epcg        as _epcg   on  $projection.BillingDocument     = _epcg.invoice_no
                                                       and $projection.BillingDocumentItem = _epcg.invoice_item
  association [0..1] to ztt_inv_rodtep      as _rodtep on  $projection.BillingDocument     = _rodtep.invoice_no
                                                       and $projection.BillingDocumentItem = _rodtep.invoice_item
  association [0..1] to ztt_advinv_head     as _ddb    on  $projection.BillingDocument     = _ddb.invoice_no
                                                       and $projection.BillingDocumentItem = _ddb.invoice_item

//  association [0..1] to C_BillingDocumentFs as _ship   on  $projection.BillingDocument = _ship.BillingDocument
{

  key  _invitem.BillingDocument                         as BillingDocument,
  key  _invitem.BillingDocumentItem                     as BillingDocumentItem,
       _invitem.BillingQuantityUnit                     as BillingQuantityUnit,
       _invitem.BillingDocumentItemText                 as Product,
       _invitem.Product                                 as ProductCode,
       @Semantics.quantity.unitOfMeasure : 'BillingQuantityUnit'
       _invitem.BillingQuantity                         as BillingQuantity,
       _invitem.TransactionCurrency                     as BillingAmountCurrency,
       @Semantics.amount.currencyCode : 'BillingAmountCurrency'
       _invitem.NetAmount                               as BillingAmount,
       _inv.BillingDocumentDate                         as BillingDate,
       _inv.DistributionChannel,
       @Semantics.amount.currencyCode : 'BillingAmountCurrency'
       currency_conversion(
       amount             => _invitem.NetAmount,
       source_currency    => _invitem.TransactionCurrency,   //cast('USD' as abap.cuky),
       target_currency    => cast('INR' as abap.cuky),
       exchange_rate_date => _inv.BillingDocumentDate ) as BillingAmountInr,
       _Head.status                                     as Status,
       _Head.status1,
       case
       when ( _Head.invoice_no   is not null and _Head.invoice_item is not null )   then 'Submitted'
       when ( _adc.invoice_no    is not null and _adc.invoice_item is not null )    then 'Updated'
       when ( _epcg.invoice_no   is not null and _epcg.invoice_item is not null )   then 'Updated'
       when ( _rodtep.invoice_no is not null and _rodtep.invoice_item is not null ) then 'Updated'
       when ( _coo.invoice_no    is not null and _coo.invoice_item is not null )    then 'Updated'
       when ( _ddb.invoice_no    is not null and _ddb.invoice_item is not null )    then 'Updated'
       else  'Pending' end                              as status02,
       cast('INR' as waers)                             as InvAmtINRCurrency,
       _inv.YY1_ShippingbillNo_BDH                      as ShippingbillNo
       //                               as Shippingbilldt

}
where
  _invitem.BillingQuantity != 0
