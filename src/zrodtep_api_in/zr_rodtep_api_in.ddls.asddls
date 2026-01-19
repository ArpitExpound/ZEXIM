@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface Root View for RODTEP'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZR_RODTEP_API_IN
  as select from ZI_RODTEP_API_IN
{
  key Headid,
      SystemNo,
      RodtepEcsno,
      RodtepIssuedt,
      ValidtyDt,
      LcifCurr,
      @Semantics.amount.currencyCode: 'LcifCurr'
      AmtInr,
      PortReg,
      NoShpbill,
      ShpbillYear,
      ShipbillRealstat,
      Status,
      Remark1,
      user_input_tetx
}
