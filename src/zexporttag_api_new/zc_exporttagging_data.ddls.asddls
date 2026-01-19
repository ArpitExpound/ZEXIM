@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Export Tagging Data'
@Metadata.allowExtensions: true
define root view entity ZC_EXPORTTAGGING_DATA
  provider contract transactional_query
  as projection on ZI_ROOT_EXPORTTAGGING_DATA
{

  key Itemid,
  key InvoiceNo,
  key InvoiceItem,
      Headid,
      Matnr,
      Invunit,
      Invqty,
      Invcurr,
      Invamt,
      AdvNo,
      Advunit,
      Advqty,
      Advcurr,
      Advamt,
      Invcurrfc,
      Invamtfc,
      Land1,
      FobamtCurr,
      Fobamt,
      DdbRate,
      DdbValue,
      DdbValc,
      InvamtInr,
      InvamtInrc,
      RodtepIssuedt,
      RoadtepRate,
      RoadtepValue,
      RoadtepValc,
      RoadtepInramt,
      RoadtepInrcur,
      lic_type

}
