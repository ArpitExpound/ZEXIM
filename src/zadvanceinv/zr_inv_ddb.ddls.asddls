@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Duty Draw Back View'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}

define view entity ZR_INV_DDB
  as select from ztt_inv_ddb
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
      @Semantics.amount.currencyCode : 'fobamt_curr'
      fobamt       as fobamt,
      fobamt_curr  as fobamt_curr,

      ddb_rate,
      @Semantics.amount.currencyCode : 'ddb_valc'
      ddb_value,
      ddb_valc,


      _ADV_HEAD
}
