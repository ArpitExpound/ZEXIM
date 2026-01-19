@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection View head'
@Metadata.allowExtensions: true
define root view entity zi_advlicpo_head 
provider contract transactional_query
as projection on ZR_ADVLICPO_HEAD

{
     
    @EndUserText.label: 'Purchase Order'
    key PurchaseOrder,
    key PurchaseOrderItem,
//    @ObjectModel.text.element: [ 'ProductName' ]
    Material,
    Headid,
    @EndUserText.label: 'Purchase Order Unit'
    OrderQuantityUnit,
    @EndUserText.label: 'Purchase Order Quantity'
    @Semantics.quantity.unitOfMeasure : 'orderquantityunit'
    orderquantity,
    @EndUserText.label: 'Purchase Order Currency'
    DocumentCurrency,
    DocumentCurrency02,
    @EndUserText.label: 'Purchase Order Amount In INR'
     @Semantics.amount.currencyCode : 'DocumentCurrency02'
    poamtinr,
    @EndUserText.label: 'Purchase Order Amount In USD'    
    @Semantics.amount.currencyCode : 'documentcurrency'
    poamtusd,
    @EndUserText.label: 'Reference Purchase Order'
    refpo,
    @EndUserText.label: 'Status'
    status,
    @EndUserText.label: 'Status'
    @Semantics.imageUrl: true
    PicUrl,
//    @EndUserText.label: 'Sub Status'
//    zsub_status, 
//    @Semantics.text: true
@EndUserText.label: 'Material Text'
    ProductName,
    
    /* Associations */
    _ADV_ITEM : redirected to composition child zi_advlicpo_adc,
    _igcr : redirected to composition child zi__igcr_bond,
    _EPCG : redirected to composition child ZI_EPCG,
    _RODTEP : redirected to composition child ZI_RODTEP,
    _COO    : redirected to composition child zi_coo
    
}
