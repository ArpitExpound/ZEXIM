@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Export Tagging Data'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED }

define root view entity ZI_ROOT_EXPORTTAGGING_DATA
  as select from ZI_EXPORTTAGGIGN_DATA
{

  key Itemid,
  key InvoiceNo,
  key InvoiceItem,
      Headid,
      Matnr,
      Invunit,
      @Semantics.quantity.unitOfMeasure: 'Invunit'
      Invqty,
      Invcurr,
      @Semantics.amount.currencyCode: 'Invcurr'
      Invamt,
      AdvNo,
      Advunit,
      @Semantics.quantity.unitOfMeasure: 'Advunit'
      Advqty,
      Advcurr,
      @Semantics.amount.currencyCode: 'Advcurr'
      Advamt,
      Invcurrfc,
      @Semantics.amount.currencyCode: 'Invcurrfc'
      Invamtfc,
      Land1,
      FobamtCurr,
      @Semantics.amount.currencyCode: 'FobamtCurr'
      Fobamt,
      DdbRate,
      @Semantics.amount.currencyCode: 'DdbValc'
      DdbValue,
      DdbValc,
      @Semantics.amount.currencyCode: 'InvamtInrc'
      InvamtInr,
      InvamtInrc,
      RodtepIssuedt,
      RoadtepRate,
      @Semantics.amount.currencyCode: 'RoadtepValc'
      RoadtepValue,
      RoadtepValc,
      @Semantics.amount.currencyCode: 'RoadtepInrcur'
      RoadtepInramt,
      RoadtepInrcur,
      lic_type

}
where
      InvoiceNo   is not initial
  and InvoiceItem is not initial
