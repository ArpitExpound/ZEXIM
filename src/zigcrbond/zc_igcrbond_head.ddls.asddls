@EndUserText.label: 'Consuption View for IGCR Bond'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.allowExtensions: true
define root view entity ZC_IGCRBOND_HEAD
  provider contract transactional_query
  as projection on ZI_IGCRBOND_HEAD
{
  key Id,
      @EndUserText.label: 'System No'
      SystemNo,
      @EndUserText.label: 'File No'
      FileNo,
      @EndUserText.label: 'Bond No'
      BondNo,
      @EndUserText.label: 'Bond Date'
      BondDate,
      @EndUserText.label: 'Bond Amount'
      @Semantics.amount.currencyCode : 'BondCurrency'
      BondAmount,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CurrencyStdVH', element: 'Currency' } }]
      @EndUserText.label: 'Bond Amount Currency'
      BondCurrency,
      @EndUserText.label: 'Exchange Rate'
      ExRate,
      @EndUserText.label: 'BG %'
      BgPerct,
      @EndUserText.label: 'BG Amount'
      BgAmount,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CurrencyStdVH', element: 'Currency' } }]
      @EndUserText.label: 'BG Amount Currency'
      BgCurrency,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZC_PORTMASTER', element: 'text' } }]     //ADDED BY TM ON 24/02/2025      
      @EndUserText.label: 'BG Port Code'
      BgPortCode,
      @EndUserText.label: 'Bond Exp. Date'
      BondExpDate,
      @EndUserText.label: 'Amendment Qty'
      AmendmentQty,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_UnitOfMeasureStdVH', element: 'UnitOfMeasure' } }]
      @EndUserText.label: 'Amendment Qty UOM'
      AmendmentQtyUnit,
      @EndUserText.label: 'Amendment Date'
      AmendmentDate,
      //      @Consumption.valueHelpDefinition.useForValidation: true
      @EndUserText.label: 'Status'
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZI_STATUS', element: 'text' },useForValidation: true }]
      Status,
      Criticality,
      @EndUserText.label: 'Remark'
      Remark1,
      @EndUserText.label: 'User Input'      
      user_input_tetx,      
      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt,
      @EndUserText.label: 'Availaible Balance'      
      BAL_AMT,
      /* Associations */
      _IGCRBOND_ITEM : redirected to composition child ZC_IGCRBOND_ITEM
}
