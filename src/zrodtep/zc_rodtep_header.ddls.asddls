@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for RODTEP Header table'
@Metadata.allowExtensions: true
define root view entity ZC_RODTEP_HEADER
  provider contract transactional_query
  as projection on ZI_RODTEP_HEAD
{
  key Headid,
      @EndUserText.label: 'System No.'
      SystemNo,
      @EndUserText.label: 'RodTep Escript No.'
      RodtepEcsno,
      @EndUserText.label: 'RodTep Issue Date'
      RodtepIssuedt,
      @EndUserText.label: 'Validity Date'
      ValidtyDt,
      @Consumption.valueHelpDefinition: [{ entity: { name:'I_Currency', element: 'Currency'  } }]
      @EndUserText.label: 'Currency'
      LcifCurr,
      @EndUserText.label: 'Escript value in INR'
      @Semantics.amount.currencyCode : 'LcifCurr'
      AmtInr,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZC_PORTMASTER', element: 'text' } }]            
      @EndUserText.label: 'Port of Registration'
      PortReg,
      @EndUserText.label: 'No. of Shipping Bills in Script'
      NoShpbill,
      @EndUserText.label: 'Shipping Bill Year'
      ShpbillYear,
      @EndUserText.label: 'Shipping Bill Realisation Status'
      ShipbillRealstat,
      @Consumption.valueHelpDefinition: [{ entity: { name:'ZI_STATUS',
                                          element: 'value_low'  } }]
      @EndUserText.label: 'Status'
      Status,
      Criticality,
      @EndUserText.label: 'Remark 1'
      Remark1,
      @EndUserText.label: 'User Input'      
      user_input_tetx,
      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt,
      @EndUserText.label: 'Availaible Balance'      
      AVL_BAL
}
