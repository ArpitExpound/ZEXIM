@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Rodtep View'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}

define view entity ZR_INV_RODTEP
  as select from ztt_inv_rodtep
  association to parent ZR_ADVINV_HEAD as _ADV_HEAD on  $projection.invoiceno   = _ADV_HEAD.BillingDocument
                                                    and $projection.invoiceitem = _ADV_HEAD.BillingDocumentItem
{
  key itemid       as Itemid,
  key invoice_no   as invoiceno,
  key invoice_item as invoiceitem,
      headid       as Headid,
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
      rodtep_issuedt,
      roadtep_rate,
      @Semantics.amount.currencyCode : 'roadtep_valc'
      roadtep_value,
      roadtep_valc,
      @Semantics.amount.currencyCode : 'roadtep_inrcur'
      roadtep_inramt,
      roadtep_inrcur,

      _ADV_HEAD

}
