@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'EPCG Tagging Projection View'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define root view entity zc_invepcg_sh
  provider contract transactional_query
  as projection on ZI_INVEPCG_SH
{

           @UI.hidden: true
           @EndUserText.label: 'Head Id'
  key      Headid,

           /*           @UI.hidden: true
                      @EndUserText.label: 'Item No'
             key      Itemid,

           */
           @UI.hidden: true
           @EndUserText.label: 'System No'
           SystemNo,
           @EndUserText.label: 'Line Item No'
           itemno,

           @EndUserText.label: 'Advance Licence File No'
           FileNo,

           /*           @UI.hidden: true
                      @EndUserText.label: 'Item No'
                      Impitem,

           */

           @EndUserText.label: 'Advance Licence No.'
           Advno,

           @EndUserText.label: 'Material'
           Matnr,

           @UI.hidden: true
           @EndUserText.label: 'Quantity Unit'
           ibaseunit,

           @Semantics.quantity.unitOfMeasure : 'ibaseunit'
           @EndUserText.label: 'Quantity'
           iquatity,

           @UI.hidden: true
           @EndUserText.label: 'Amount Currency'
           ImpinrCurr,

           @Semantics.amount.currencyCode : 'ImpinrCurr'
           @EndUserText.label: 'Amount'
           ImpinrAmount,

           @Semantics.amount.currencyCode : 'ImpinrCurr'
           @EndUserText.label: 'Available Balance Amount'
           AVL_BAL,

           @Semantics.quantity.unitOfMeasure : 'ibaseunit'
           @EndUserText.label: 'Available Balance Quantity'
           avl_qty,

           /*           @UI.hidden: true
                      @EndUserText.label: 'Amount Currency'
                      ImpinrCurr,

                      @Semantics.amount.currencyCode : 'ImpCurr'
                      @EndUserText.label: 'Amount in FC'
                      ImpinrAmount
           */
           Zcategory
}
where
  Zcategory = 'Export'
