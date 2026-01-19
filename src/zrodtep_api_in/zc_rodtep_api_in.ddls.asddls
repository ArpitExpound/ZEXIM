@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consuption View For RODTEP API'
@ObjectModel.modelingPattern: #ANALYTICAL_QUERY
@ObjectModel.supportedCapabilities: [#ANALYTICAL_QUERY]
define root view entity ZC_RODTEP_API_IN
  provider contract transactional_query
  as projection on ZR_RODTEP_API_IN
{
  key Headid,
      SystemNo,
      RodtepEcsno,
      RodtepIssuedt,
      ValidtyDt,
      LcifCurr,
      AmtInr,
      PortReg,
      NoShpbill,
      ShpbillYear,
      ShipbillRealstat,
      Status,
      Remark1,
      user_input_tetx
}
