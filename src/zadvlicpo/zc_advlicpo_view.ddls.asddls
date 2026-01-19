@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Basic View'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
/*+[hideWarning] { "IDS" : [ "CARDINALITY_CHECK" ]  } */
define view entity Zc_ADVLICPO_vIEW
  as select from I_PurchaseOrderItemAPI01 as _Poitem
  association [0..1] to I_PurchaseOrderAPI01 as _Pohead on $projection.PurchaseOrder = _Pohead.PurchaseOrder
  association [0..1] to ztt_advpo_head       as _Head   on $projection.PurchaseOrder = _Head.purchaseorder
                                                       and $projection.PurchaseOrderItem = _Head.purchaseorderitem   
  association [0..1] to ztt_advpo_adc        as _adc    on $projection.PurchaseOrder = _adc.purchaseorder
                                                      and $projection.PurchaseOrderItem = _adc.purchaseorderitem
  association [0..1] to ztt_epcg             as _epcg   on $projection.PurchaseOrder = _epcg.purchaseorder
                                                      and $projection.PurchaseOrderItem = _epcg.purchaseorderitem
  association [0..1] to ztt_rodtep           as _rodtep on $projection.PurchaseOrder = _rodtep.purchaseorder
                                                       and $projection.PurchaseOrderItem = _rodtep.purchaseorderitem
  association [0..1] to ztt_coo              as _coo    on $projection.PurchaseOrder = _coo.purchaseorder
                                                       and $projection.PurchaseOrderItem = _coo.purchaseorderitem
  association [0..1] to ztt_igcr_bond        as _igcr   on $projection.PurchaseOrder = _igcr.purchaseorder
                                                      and $projection.PurchaseOrderItem = _igcr.purchaseorderitem
{
  key _Poitem.PurchaseOrder,
  key _Poitem.PurchaseOrderItem,
      _Poitem.Material,
      _Poitem.PurchaseOrderQuantityUnit                                                                   as OrderQuantityUnit,
      @Semantics.quantity.unitOfMeasure : 'OrderQuantityUnit'
      sum(_Poitem.OrderQuantity)                                                                          as orderquantity,
      _Poitem.DocumentCurrency                                                                            as DocumentCurrency,
      cast('INR' as abap.cuky( 5 ))                                                                       as DocumentCurrency02,
      @Semantics.amount.currencyCode: 'DocumentCurrency02'
      @DefaultAggregation: #FORMULA
      sum(cast(_Poitem.NetAmount as abap.dec( 13, 2 )) * cast(_Pohead.ExchangeRate as abap.dec( 13, 2 ))) as poamtinr,
      @Semantics.amount.currencyCode: 'DocumentCurrency'

      sum(_Poitem.NetAmount)                                                                              as poamtusd,
      _Head.refpo                                                                                         as refpo,
      case
      when _adc.purchaseorder is not null then 'True'
      when _epcg.purchaseorder is not null then 'True'
      when _rodtep.purchaseorder is not null then 'True'
      when _coo.purchaseorder is not null then 'True'
      when _igcr.purchaseorder is not null then 'True' else  ' ' end                                      as status
      
//      case _Head.zsub_status when 'Submitted' then 'Submitted'
//      else 'Notsubmitted' end as zsub_status


      //        currency_conversion(
      //        amount             => _Poitem.NetAmount,
      //        source_currency    => DocumentCurrency,
      //        target_currency    => cast('INR' as abap.cuky),
      //        exchange_rate_date => $session.system_date
      //      )        as PriceInAUD



}
where
  _Pohead.PurchaseOrderType = 'ZIMP'
  and ( _Pohead.CompanyCode != '3000'  and _Pohead.CompanyCode != '5000' )
   group by
  _Poitem.PurchaseOrder,
  _Poitem.PurchaseOrderItem,
  _Poitem.PurchaseOrderQuantityUnit,
  _Poitem.DocumentCurrency,
  _Head.refpo,
  _adc.purchaseorder,
  _epcg.purchaseorder,
  _rodtep.purchaseorder,
  _coo.purchaseorder,
  _igcr.purchaseorder,
  _Pohead.ExchangeRate,
  _Poitem.Material
//  _Head.zsub_status 
