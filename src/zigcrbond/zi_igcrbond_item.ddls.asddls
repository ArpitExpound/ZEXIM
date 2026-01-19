@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for IGCR Bond Item'

define view entity ZI_IGCRBOND_ITEM
  as select from zigcrbond_item
  association to parent ZI_IGCRBOND_HEAD as _IGCRBOND_HEAD on $projection.HeaderId = _IGCRBOND_HEAD.Id

{
  key itemid           as Itemid,
      header_id        as HeaderId,
      lineitem         as LineItem,
      matnr            as Matnr,
      maktx            as Maktx,
      @Semantics.quantity.unitOfMeasure : 'Baseunit'
      quatity          as Quatity,
      baseunit         as Baseunit,
      hns_code         as HnsCode,
      hns_desc         as hns_desc,
      material_rate    as MaterialRate,
      @Semantics.amount.currencyCode : 'AssessableWaerk'
      assessable_value as AssessableValue,
      assessable_waerk as AssessableWaerk,
      @Semantics.amount.currencyCode : 'BasicWaerk'
      basic_sws        as BasicSws,
      basic_waerk      as BasicWaerk,
      @Semantics.amount.currencyCode : 'IgstWaerk'
      igst             as Igst,
      igst_waerk       as IgstWaerk,
      @Semantics.amount.currencyCode : 'TotalDutyWaerk'
      total_duty       as TotalDuty,
      total_duty_waerk as TotalDutyWaerk,
      remark_2         as Remark2,
      user_input_tetx,
      @Semantics.user.createdBy: true
      created_by       as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at       as CreatedAt,
      @Semantics.user.localInstanceLastChangedBy: true
      last_changed_by  as LastChangedBy,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      last_changed_at  as LastChangedAt,

      _IGCRBOND_HEAD


}
