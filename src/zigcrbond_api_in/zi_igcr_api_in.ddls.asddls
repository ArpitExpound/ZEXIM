@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interfcae View for IGCR bond API INBOUND'
@Metadata.ignorePropagatedAnnotations: true

define view entity ZI_IGCR_API_IN
  as select from ZI_IGCRBOND_HEAD as _IGCRBOND_HEAD
  association [0..*] to zigcrbond_item as igcrbond_item on igcrbond_item.header_id = _IGCRBOND_HEAD.Id

{
  key igcrbond_item.itemid           as Itemid,
  key _IGCRBOND_HEAD.Id,
      igcrbond_item.header_id        as HeaderId,
      igcrbond_item.lineitem         as LineItem,
      igcrbond_item.matnr            as Matnr,
      igcrbond_item.maktx            as Maktx,
      @Semantics.quantity.unitOfMeasure : 'Baseunit'
      igcrbond_item.quatity          as Quatity,
      igcrbond_item.baseunit         as Baseunit,
      igcrbond_item.hns_code         as HnsCode,
      igcrbond_item.hns_desc         as hns_desc,
      igcrbond_item.material_rate    as MaterialRate,
      @Semantics.amount.currencyCode : 'AssessableWaerk'
      igcrbond_item.assessable_value as AssessableValue,
      igcrbond_item.assessable_waerk as AssessableWaerk,
      @Semantics.amount.currencyCode : 'BasicWaerk'
      igcrbond_item.basic_sws        as BasicSws,
      igcrbond_item.basic_waerk      as BasicWaerk,
      @Semantics.amount.currencyCode : 'IgstWaerk'
      igcrbond_item.igst             as Igst,
      igcrbond_item.igst_waerk       as IgstWaerk,
      @Semantics.amount.currencyCode : 'TotalDutyWaerk'
      igcrbond_item.total_duty       as TotalDuty,
      igcrbond_item.total_duty_waerk as TotalDutyWaerk,
      igcrbond_item.remark_2         as Remark2,
      igcrbond_item.user_input_tetx as user_input_tetx2,


      _IGCRBOND_HEAD.SystemNo,
      _IGCRBOND_HEAD.FileNo,
      _IGCRBOND_HEAD.BondNo,
      _IGCRBOND_HEAD.BondDate,
      @Semantics.amount.currencyCode: 'BondCurrency'
      _IGCRBOND_HEAD.BondAmount,
      _IGCRBOND_HEAD.BondCurrency,
      _IGCRBOND_HEAD.ExRate,
      _IGCRBOND_HEAD.BgPerct,
      @Semantics.amount.currencyCode: 'BgCurrency'
      _IGCRBOND_HEAD.BgAmount,
      _IGCRBOND_HEAD.BgCurrency,
      _IGCRBOND_HEAD.BgPortCode,
      _IGCRBOND_HEAD.BondExpDate,
      @Semantics.quantity.unitOfMeasure: 'AmendmentQtyUnit'
      _IGCRBOND_HEAD.AmendmentQty,
      _IGCRBOND_HEAD.AmendmentQtyUnit,
      _IGCRBOND_HEAD.AmendmentDate,
      _IGCRBOND_HEAD.Status,
      _IGCRBOND_HEAD.Criticality,
      _IGCRBOND_HEAD.Remark1,
      _IGCRBOND_HEAD.user_input_tetx as user_input_tetx,
      @Semantics.amount.currencyCode: 'BgCurrency'
      _IGCRBOND_HEAD.BAL_AMT,
      _IGCRBOND_HEAD._IGCRBOND_ITEM


}
