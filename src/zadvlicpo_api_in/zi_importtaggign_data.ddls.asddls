@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Import Tagging New Data'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_IMPORTTAGGIGN_DATA
  as select from ztt_advpo_adc
{
  key itemid            as Itemid,
  key purchaseorder     as Purchaseorder,
  key purchaseorderitem as Purchaseorderitem,
      headid            as Headid,
      material2          as Material,
      invunit           as Invunit,
      @Semantics.quantity.unitOfMeasure: 'Invunit'
      invqty            as Invqty,
      invcurr           as Invcurr,
      @Semantics.amount.currencyCode: 'Invcurr'
      invamt            as Invamt,
      adv_no            as AdvNo,
      advunit           as Advunit,
      @Semantics.quantity.unitOfMeasure: 'Advunit'
      advqty            as Advqty,
      advcurr           as Advcurr,
      @Semantics.amount.currencyCode: 'Advcurr'
      advamt            as Advamt,
      cast('' as waers) as AdvcurrUsd,
      @Semantics.amount.currencyCode: 'AdvcurrUsd'
      cast(0 as dmbtr)  as AdvamtUsd,
      'Advance Licence' as LicType
}

union all select from ztt_coo
{
  key itemid            as Itemid,
  key purchaseorder     as Purchaseorder,
  key purchaseorderitem as Purchaseorderitem,
      headid            as Headid,
      material          as Material,
      invunit           as Invunit,
      //      @Semantics.quantity.unitOfMeasure: 'Invunit'
      invqty            as Invqty,
      invcurr           as Invcurr,
      //      @Semantics.amount.currencyCode: 'Invcurr'
      invamt            as Invamt,
      adv_no            as AdvNo,
      advunit           as Advunit,
      //      @Semantics.quantity.unitOfMeasure: 'Advunit'
      advqty            as Advqty,
      advcurr           as Advcurr,
      //      @Semantics.amount.currencyCode: 'Advcurr'
      advamt            as Advamt,
      cast('' as waers) as AdvcurrUsd,
      //      @Semantics.amount.currencyCode: 'AdvcurrUsd'
      cast(0 as dmbtr)  as AdvamtUsd,
      'Coo Licence'     as LicType
}

union all select from ztt_epcg
{
  key itemid            as Itemid,
  key purchaseorder     as Purchaseorder,
  key purchaseorderitem as Purchaseorderitem,
      headid            as Headid,
      material          as Material,
      invunit           as Invunit,
      //      @Semantics.quantity.unitOfMeasure: 'Invunit'
      invqty            as Invqty,
      invcurr           as Invcurr,
      //      @Semantics.amount.currencyCode: 'Invcurr'
      invamt            as Invamt,
      adv_no            as AdvNo,
      advunit           as Advunit,
      //      @Semantics.quantity.unitOfMeasure: 'Advunit'
      advqty            as Advqty,
      advcurr           as Advcurr,
      //      @Semantics.amount.currencyCode: 'Advcurr'
      advamt            as Advamt,
      cast('' as waers) as AdvcurrUsd,
      //      @Semantics.amount.currencyCode: 'AdvcurrUsd'
      cast(0 as dmbtr)  as AdvamtUsd,
      'EPCG Licence'    as LicType
}

union all select from ztt_igcr_bond
{
  key itemid            as Itemid,
  key purchaseorder     as Purchaseorder,
  key purchaseorderitem as Purchaseorderitem,
      headid            as Headid,
      product          as Material,
      invunit           as Invunit,
      //      @Semantics.quantity.unitOfMeasure: 'Invunit'
      invqty            as Invqty,
      invcurr           as Invcurr,
      //      @Semantics.amount.currencyCode: 'Invcurr'
      invamt            as Invamt,
      adv_no            as AdvNo,
      advunit           as Advunit,
      //      @Semantics.quantity.unitOfMeasure: 'Advunit'
      advqty            as Advqty,
      advcurr           as Advcurr,
      //      @Semantics.amount.currencyCode: 'Advcurr'
      advamt            as Advamt,
      cast('' as waers) as AdvcurrUsd,
      //      @Semantics.amount.currencyCode: 'AdvcurrUsd'
      cast(0 as dmbtr)  as AdvamtUsd,
      'IGCR Licence'    as LicType
}

union all select from ztt_rodtep
{
  key itemid            as Itemid,
  key purchaseorder     as Purchaseorder,
  key purchaseorderitem as Purchaseorderitem,
      headid            as Headid,
      material          as Material,
      invunit           as Invunit,
      //      @Semantics.quantity.unitOfMeasure: 'Invunit'
      invqty            as Invqty,
      invcurr           as Invcurr,
      //      @Semantics.amount.currencyCode: 'Invcurr'
      invamt            as Invamt,
      adv_no            as AdvNo,
      advunit           as Advunit,
      //      @Semantics.quantity.unitOfMeasure: 'Advunit'
      advqty            as Advqty,
      advcurr           as Advcurr,
      //      @Semantics.amount.currencyCode: 'Advcurr'
      advamt            as Advamt,
      cast('' as waers) as AdvcurrUsd,
      //      @Semantics.amount.currencyCode: 'AdvcurrUsd'
      cast(0 as dmbtr)  as AdvamtUsd,
      'RODTEP Licence'  as LicType
};
