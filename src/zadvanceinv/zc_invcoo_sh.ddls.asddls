@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'COO Tagging View'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define root view entity ZC_INVCOO_SH
  as select from ZI_INVCOO_SH
{



           @UI.hidden: true
           @EndUserText.label: 'Head Id'
  key      Headid,

           /*          @UI.hidden: true
                     @EndUserText.label: 'Item No'
            key      Itemid,
          */
           @UI.hidden: true
           @EndUserText.label: 'System No'
           SystemNo,

           /*           @EndUserText.label: 'Advance Licence File No'
                      FileNo,

                      @UI.hidden: true
                      @EndUserText.label: 'Item No'
                      Impitem,

           */
           @EndUserText.label: 'FTA Certificate No.'
           fta_cer_no,


           @EndUserText.label: 'Material'
           Matnr,

           @UI.hidden: true
           @EndUserText.label: 'Quantity Unit'
           ibaseunit,

           @Semantics.quantity.unitOfMeasure : 'ibaseunit'
           @EndUserText.label: 'Quantity'
           iquatity,

           @UI.hidden: true
           @EndUserText.label: 'Currency'
           duty_save_curr,

           @Semantics.amount.currencyCode: 'duty_save_curr'
           @EndUserText.label: 'Available Balance Amount'
           AVL_BAL,

           @Semantics.quantity.unitOfMeasure : 'ibaseunit'
           @EndUserText.label: 'Available Balance Quantity'
           AVL_QTY



           /*           @UI.hidden: true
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
                      ImpAmount

           */

}
where
  ZCategory = 'EXPORT'
