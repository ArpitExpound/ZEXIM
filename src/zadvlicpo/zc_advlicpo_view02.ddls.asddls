//@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection View'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity Zc_ADVLICPO_vIEW02 
as select from Zc_ADVLICPO_vIEW
{
    key PurchaseOrder,
    key PurchaseOrderItem,
    Material,
    OrderQuantityUnit,
    @Semantics.quantity.unitOfMeasure : 'OrderQuantityUnit'
    orderquantity,
    DocumentCurrency,
    DocumentCurrency02,
    @Semantics.amount.currencyCode: 'DocumentCurrency02'
    poamtinr,
    @Semantics.amount.currencyCode: 'DocumentCurrency'
    poamtusd,
    refpo,
    status,
    //'True' as status02
    case
   when status is not initial then 'True' 
   else 'Initial' end as status02
//   zsub_status
//   case 
//   when  zsub_status is not initial then 'Submitted'
//   else 'Notsubmitted' end as zsub_statust 
    
}
