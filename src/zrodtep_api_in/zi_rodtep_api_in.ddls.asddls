@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for RODTEP API'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_RODTEP_API_IN
  as select from ztt_rodtep_head
{
  key headid            as Headid,
      system_no         as SystemNo,
      rodtep_ecsno      as RodtepEcsno,
      rodtep_issuedt    as RodtepIssuedt,
      validty_dt        as ValidtyDt,
      lcif_curr         as LcifCurr,
      @Semantics.amount.currencyCode: 'LcifCurr'
      amt_inr           as AmtInr,
      port_reg          as PortReg,
      no_shpbill        as NoShpbill,
      shpbill_year      as ShpbillYear,
      shipbill_realstat as ShipbillRealstat,
      status            as Status,
      remark_1          as Remark1,
      user_input_tetx   as user_input_tetx

}
