@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consuption View for IGCR Bond Item'
@Metadata.allowExtensions: true
define view entity ZC_IGCRBOND_ITEM
  as projection on ZI_IGCRBOND_ITEM
{
  key Itemid,
      @EndUserText.label: 'Header ID'
      HeaderId,
      
      @EndUserText.label: 'Sr.No.'
      LineItem,
      
      @EndUserText.label: 'Material'
//      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_ProductStdVH', element: 'Product' } }]
      Matnr,
      @EndUserText.label: 'Material Description'
      Maktx,
      @EndUserText.label: 'Quantity'
      Quatity,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_UnitOfMeasureStdVH', element: 'UnitOfMeasure' } }]
      @EndUserText.label: 'Unit'
      Baseunit,
      @EndUserText.label: 'HSN Code'
      HnsCode,
      @EndUserText.label: 'HSN Description'
      hns_desc,
      @EndUserText.label: 'Material Rate'
      MaterialRate,
      @EndUserText.label: 'Assessable Value'
      AssessableValue,
      @EndUserText.label: 'Assessable Value Currency'
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CurrencyStdVH', element: 'Currency' } }]
      AssessableWaerk,
      @EndUserText.label: 'Basic + SWS'
      BasicSws,
      @EndUserText.label: 'Basic + SWS(Curr.)'
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CurrencyStdVH', element: 'Currency' } }]
      BasicWaerk,
      @EndUserText.label: 'IGST'
      Igst,
      @EndUserText.label: 'IGST Currency'
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CurrencyStdVH', element: 'Currency' } }]
      IgstWaerk,
      @EndUserText.label: 'Total Duty'
      TotalDuty,
      @EndUserText.label: 'Total Duty Currecy'
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CurrencyStdVH', element: 'Currency' } }]
      TotalDutyWaerk,
      @EndUserText.label: 'Remark'      
      Remark2,
      @EndUserText.label: 'User Input'      
      user_input_tetx,
      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt,
      /* Associations */
      _IGCRBOND_HEAD : redirected to parent ZC_IGCRBOND_HEAD
}
