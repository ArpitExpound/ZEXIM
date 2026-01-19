@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Import Tagging New Data'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZC_IMPORTTAGGIGN_DATA
  provider contract transactional_query
  as projection on ZR_IMPORTTAGGIGN_DATA
{

  key Itemid,
  key Purchaseorder,
  key Purchaseorderitem,
      Headid,
      Material,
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
      AdvcurrUsd,
      @Semantics.amount.currencyCode: 'AdvcurrUsd'
      AdvamtUsd,
      LicType

}
