@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'EPCG View'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}

define view entity ZR_INV_EPCG
  as select from ztt_inv_epcg
  association to parent ZR_ADVINV_HEAD as _ADV_HEAD on  $projection.invoiceno   = _ADV_HEAD.BillingDocument
                                                    and $projection.invoiceitem = _ADV_HEAD.BillingDocumentItem
{
  key itemid       as Itemid,
  key invoice_no   as invoiceno,
  key invoice_item as invoiceitem,
      headid       as Headid,
      matnr        as Matnr,
      matnr1       as Matnr1,      
      invunit      as Invunit,
      @Semantics.quantity.unitOfMeasure : 'invunit'
      invqty       as Invqty,
      invcurr      as Invcurr,
      @Semantics.amount.currencyCode : 'invcurr'
      invamt       as Invamt,
      adv_no       as AdvNo,
      advunit      as Advunit,
      @Semantics.quantity.unitOfMeasure : 'advunit'
      advqty       as Advqty,
      advcurr      as Advcurr,
      @Semantics.amount.currencyCode : 'advcurr'
      advamt       as Advamt,
      invcurrfc    as InvCurrFc,
      @Semantics.amount.currencyCode : 'invcurrfc'
      invamtfc     as InvAmtfc,
      @Semantics.amount.currencyCode : 'invamt_inrc'
      invamt_inr,
      invamt_inrc,

      _ADV_HEAD
}
