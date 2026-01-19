@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Help view'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define root view entity zc_advlic_inv_sh
  provider contract transactional_query
  as projection on zi_advlic_inv_sh
{

      @UI.hidden: true
      @EndUserText.label: 'Head Id'
  key Headid,
      @UI.hidden: true
      @EndUserText.label: 'Item No'
  key Itemid,

      @UI.hidden: true
      @EndUserText.label: 'System No'
      SystemNo,

      @EndUserText.label: 'Line Item No'
      itemno,      

      @EndUserText.label: 'Advance Licence File No'
      FileNo,
      @EndUserText.label: 'Advance Licence No.'
      AdvNo,
      Status,

      @UI.hidden: true
      @EndUserText.label: 'Item No'
      Impitem,
      Zcategory,
      @EndUserText.label: 'Material'
      Matnr,
      ImpitemLicno,

      @EndUserText.label: 'Quantity Unit'
      Ibaseunit,
      @Semantics.quantity.unitOfMeasure : 'Ibaseunit'
      @EndUserText.label: 'Quantity'
      Iquatity,
      @EndUserText.label: 'HSN Code'
      IhnsCode,
      @EndUserText.label: 'HSN Code Des'
      IhnsDesc,

      @UI.hidden: true
      @EndUserText.label: 'Amount Currency'
      ImpCurr,
      @UI.hidden: true
      @Semantics.amount.currencyCode : 'ImpCurr'
      ImpAmount,
      @UI.hidden: true
      @EndUserText.label: 'Amount Currency'
      ImpamdCurr,
      @UI.hidden: true
      @Semantics.amount.currencyCode : 'ImpamdCurr'
      ImpamdAmount,
//      @UI.hidden: true
      @EndUserText.label: 'Amount Currency'
      ImpinrCurr,
      @Semantics.amount.currencyCode : 'ImpinrCurr'
      @EndUserText.label: 'Amount'
      impinramount,
      @Semantics.amount.currencyCode : 'ImpinrCurr'
      @EndUserText.label: 'Availaible Amount'
      avai_amt,
      @Semantics.quantity.unitOfMeasure : 'Ibaseunit'
      @EndUserText.label: 'Availaible Quantity'
      avai_qty
}
//where                     "" COmmented HC 01.07.2025
//  Zcategory = 'EXPORT'    "" COmmented HC 01.07.2025
