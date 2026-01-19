@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption View for coo fta item'
@Metadata.allowExtensions: true

define view entity ZC_COO_FTA_ITEM
  as projection on zi_coo_fta_item
{
  key Itemid,
      @EndUserText.label: 'Header ID'
      HeaderId,

      @EndUserText.label: 'Type'
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZI_TYPE', element: 'value_low' },useForValidation: true }]
      Type,

      @EndUserText.label: 'Product'
      Product,
      @EndUserText.label: 'Quantity'
      Quantity,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_UnitOfMeasureStdVH', element: 'UnitOfMeasure' } }]
      @EndUserText.label: 'Unit'
      Baseunit,
      @Consumption.valueHelpDefinition: [{ entity: { name:'I_AE_CnsmpnTaxCtrlCode', element: 'ConsumptionTaxCtrlCode'  } }]
      @EndUserText.label: 'HSN Code'
      HsnCode,
      @EndUserText.label: 'Remark'
      Remark2,
      @EndUserText.label: 'User Input'
      user_input_tetx,
      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt,
      /* Associations */
      coo_fta_head : redirected to parent ZC_COO_FTA_HEAD

}
