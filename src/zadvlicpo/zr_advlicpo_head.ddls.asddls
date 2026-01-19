@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Root View for Advlic po'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZR_ADVLICPO_HEAD
  as select from Zc_ADVLICPO_vIEW02 as Zc_ADVLICPO_vIEW
  composition [0..*] of ZR_ADVLICPO_ADC             as _ADV_ITEM
  composition [0..*] of zr_igcr_bond                as _igcr
  composition [0..*] of ZR_EPCG                     as _EPCG
  composition [0..*] of zr_RODTEP                   as _RODTEP
  composition [0..*] of zr_coo                      as _COO
  association [0..1] to ztt_advpo_head           as _Po   on $projection.PurchaseOrder = _Po.purchaseorder
  association [0..1] to ZC_IMAGE_VIEW            as _Image on $projection.status02 = _Image.Text 
  association [0..1] to I_ProductText         as _Text     on $projection.Material = _Text.Product

{

   key Zc_ADVLICPO_vIEW.PurchaseOrder,
   key Zc_ADVLICPO_vIEW.PurchaseOrderItem,
       Zc_ADVLICPO_vIEW.Material,
   
   _Po.headid                      as Headid,
   Zc_ADVLICPO_vIEW.OrderQuantityUnit,
   @Semantics.quantity.unitOfMeasure : 'OrderQuantityUnit'
   Zc_ADVLICPO_vIEW.orderquantity,
   Zc_ADVLICPO_vIEW.DocumentCurrency,
   Zc_ADVLICPO_vIEW.DocumentCurrency02,
   @Semantics.amount.currencyCode: 'DocumentCurrency'
   Zc_ADVLICPO_vIEW.poamtinr,
   @Semantics.amount.currencyCode: 'DocumentCurrency02'
   Zc_ADVLICPO_vIEW.poamtusd,
   Zc_ADVLICPO_vIEW.refpo,
   Zc_ADVLICPO_vIEW.status02,
   Zc_ADVLICPO_vIEW.status,
//   Zc_ADVLICPO_vIEW.zsub_status,
//   Zc_ADVLICPO_vIEW.sub_statust,

   
   _Image.PicUrl,
   _Text.ProductName,
   
   
     _ADV_ITEM,
      _Po,
      _igcr,
      _EPCG,
      _RODTEP,
      _COO,
      _Image,
      _Text
      
      

}
