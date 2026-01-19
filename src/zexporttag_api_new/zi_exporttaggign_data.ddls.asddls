@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Export Tagging Data'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED }
define view entity ZI_EXPORTTAGGIGN_DATA
  as select from ztt_inv_adv
{
  key itemid            as Itemid,
  key invoice_no        as InvoiceNo,
  key invoice_item      as InvoiceItem,
      headid            as Headid,
      matnr             as Matnr,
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
      invcurrfc         as Invcurrfc,
      @Semantics.amount.currencyCode: 'Invcurrfc'
      invamtfc          as Invamtfc,
      cast('' as char3) as Land1,
      cast('' as waers) as FobamtCurr,
      @Semantics.amount.currencyCode: 'FobamtCurr'
      cast(0 as dmbtr)  as Fobamt,
      0                 as DdbRate,
      @Semantics.amount.currencyCode: 'DdbValc'
      cast(0 as dmbtr)  as DdbValue,
      cast('' as waers) as DdbValc,
      @Semantics.amount.currencyCode: 'InvamtInrc'
      cast(0 as dmbtr)  as InvamtInr,
      cast('' as waers) as InvamtInrc,
      cast('' as dats)  as RodtepIssuedt,
      0                 as RoadtepRate,
      @Semantics.amount.currencyCode: 'RoadtepValc'
      cast(0 as dmbtr)  as RoadtepValue,
      cast('' as waers) as RoadtepValc,
      @Semantics.amount.currencyCode: 'RoadtepInrcur'
      cast(0 as dmbtr)  as RoadtepInramt,
      cast('' as waers) as RoadtepInrcur,
      'Advance Licence' as lic_type
}

union all select from ztt_inv_coo
{
  key itemid            as Itemid,
  key invoice_no        as InvoiceNo,
  key invoice_item      as InvoiceItem,
      headid            as Headid,
      matnr             as Matnr,
      invunit           as Invunit,
      invqty            as Invqty,
      invcurr           as Invcurr,
      invamt            as Invamt,
      adv_no            as AdvNo,
      advunit           as Advunit,
      advqty            as Advqty,
      advcurr           as Advcurr,
      advamt            as Advamt,
      cast('' as waers) as Invcurrfc,
      cast(0 as dmbtr)  as Invamtfc,
      land1             as Land1,
      cast('' as waers) as FobamtCurr,
      cast(0 as dmbtr)  as Fobamt,
      0                 as DdbRate,
      cast(0 as dmbtr)  as DdbValue,
      cast('' as waers) as DdbValc,
      cast(0 as dmbtr)  as InvamtInr,
      cast('' as waers) as InvamtInrc,
      cast('' as dats)  as RodtepIssuedt,
      0                 as RoadtepRate,
      cast(0 as dmbtr)  as RoadtepValue,
      cast('' as waers) as RoadtepValc,
      cast(0 as dmbtr)  as RoadtepInramt,
      cast('' as waers) as RoadtepInrcur,
      'Coo Licence'     as lic_type
}
union all select from ztt_inv_ddb
{
  key itemid            as Itemid,
  key invoice_no        as InvoiceNo,
  key invoice_item      as InvoiceItem,
      headid            as Headid,
      matnr             as Matnr,
      invunit           as Invunit,
      invqty            as Invqty,
      invcurr           as Invcurr,
      invamt            as Invamt,
      adv_no            as AdvNo,
      advunit           as Advunit,
      advqty            as Advqty,
      advcurr           as Advcurr,
      advamt            as Advamt,
      cast('' as waers) as Invcurrfc,
      cast(0 as dmbtr)  as Invamtfc,
      cast('' as char3) as Land1,
      fobamt_curr       as FobamtCurr,
      fobamt            as Fobamt,
      ddb_rate          as DdbRate,
      ddb_value         as DdbValue,
      ddb_valc          as DdbValc,
      cast(0 as dmbtr)  as InvamtInr,
      cast('' as waers) as InvamtInrc,
      cast('' as dats)  as RodtepIssuedt,
      0                 as RoadtepRate,
      cast(0 as dmbtr)  as RoadtepValue,
      cast('' as waers) as RoadtepValc,
      cast(0 as dmbtr)  as RoadtepInramt,
      cast('' as waers) as RoadtepInrcur,
      'DDB Licence'     as lic_type
}
union all select from ztt_inv_epcg
{
  key itemid            as Itemid,
  key invoice_no        as InvoiceNo,
  key invoice_item      as InvoiceItem,
      headid            as Headid,
      matnr             as Matnr,
      invunit           as Invunit,
      invqty            as Invqty,
      invcurr           as Invcurr,
      invamt            as Invamt,
      adv_no            as AdvNo,
      advunit           as Advunit,
      advqty            as Advqty,
      advcurr           as Advcurr,
      advamt            as Advamt,
      cast('' as waers) as Invcurrfc,
      cast(0 as dmbtr)  as Invamtfc,
      cast('' as char3) as Land1,
      cast('' as waers) as FobamtCurr,
      cast(0 as dmbtr)  as Fobamt,
      0                 as DdbRate,
      cast(0 as dmbtr)  as DdbValue,
      cast('' as waers) as DdbValc,
      invamt_inr        as InvamtInr,
      invamt_inrc       as InvamtInrc,
      cast('' as dats)  as RodtepIssuedt,
      0                 as RoadtepRate,
      cast(0 as dmbtr)  as RoadtepValue,
      cast('' as waers) as RoadtepValc,
      cast(0 as dmbtr)  as RoadtepInramt,
      cast('' as waers) as RoadtepInrcur,
      'EPCG Licence'    as lic_type
}
union all select from ztt_inv_rodtep
{
  key itemid             as Itemid,
  key invoice_no         as InvoiceNo,
  key invoice_item       as InvoiceItem,
      headid             as Headid,
      cast('' as char40) as Matnr,
      invunit            as Invunit,
      invqty             as Invqty,
      invcurr            as Invcurr,
      invamt             as Invamt,
      adv_no             as AdvNo,
      advunit            as Advunit,
      advqty             as Advqty,
      advcurr            as Advcurr,
      advamt             as Advamt,
      cast('' as waers)  as Invcurrfc,
      cast(0 as dmbtr)   as Invamtfc,
      cast('' as char3)  as Land1,
      cast('' as waers)  as FobamtCurr,
      cast(0 as dmbtr)   as Fobamt,
      0                  as DdbRate,
      cast(0 as dmbtr)   as DdbValue,
      cast('' as waers)  as DdbValc,
      cast(0 as dmbtr)   as InvamtInr,
      cast('' as waers)  as InvamtInrc,
      rodtep_issuedt     as RodtepIssuedt,
      roadtep_rate       as RoadtepRate,
      roadtep_value      as RoadtepValue,
      roadtep_valc       as RoadtepValc,
      roadtep_inramt     as RoadtepInramt,
      roadtep_inrcur     as RoadtepInrcur,
      'Rodtep Licence'   as lic_type
};
