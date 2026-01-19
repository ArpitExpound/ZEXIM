@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Advance License Head View'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define root view entity zc_advlic_sh
  provider contract transactional_query
  as projection on ZI_ADVLIC_SH
{

           @UI.hidden: true
           @EndUserText.label: 'Head Id'
  key      Headid,

           @UI.hidden: true
           @EndUserText.label: 'Item No'
  key      Itemid,

           @UI.hidden: true
           @EndUserText.label: 'System No'
           SystemNo,

           @EndUserText.label: 'Advance Licence File No'
           FileNo,

           @UI.hidden: true
           @EndUserText.label: 'Item No'
           Impitem,

           @EndUserText.label: 'Advance Licence No.'
           AdvNo,

           @EndUserText.label: 'Material'
           Matnr,

           @UI.hidden: true
           @Semantics.quantity.unitOfMeasure : 'Ibaseunit'
           @EndUserText.label: 'Quantity'
           Iquatity,

           @UI.hidden: true
           @EndUserText.label: 'Quantity Unit'
           Ibaseunit,

           @UI.hidden: true
           @EndUserText.label: 'Amount Currency'
           ImpinrCurr,

           @Semantics.amount.currencyCode : 'ImpinrCurr'
           @EndUserText.label: 'Amount'
           ImpinrAmount,

           @UI.hidden: true
           @EndUserText.label: 'Amount Currency'
           ImpCurr,

           @Semantics.amount.currencyCode : 'ImpCurr'
           @EndUserText.label: 'Amount in FC'
           ImpAmount,

           @Semantics.quantity.unitOfMeasure: 'QUNIT'
           @EndUserText.label: 'Quantity'   
           QUANTITY,
           @UI.hidden: true
           @EndUserText.label: 'Quantity Unit'          
           QUNIT,

           @Semantics.amount.currencyCode : 'ImpinrCurr'
           @EndUserText.label: 'Availaible Amount'
           avai_amt,


           @Semantics.quantity.unitOfMeasure : 'QUNIT'
           @EndUserText.label: 'Availaible Quantity'
           avai_qty

}
//where                    "" COmmented HC 01.07.2025
//  Zcategory = 'EXPORT'   "" COmmented HC 01.07.2025
