@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consuption View For EPCG Item'
@Metadata.allowExtensions: true
define view entity ZC_EPCG_ITEM
  as projection on ZI_EPCG_ITEM
{
  key Itemid,
      @EndUserText.label: 'Header ID'
      HeaderId,
      @EndUserText.label: 'Sr.No.'
      LineItemID,
      @EndUserText.label: 'Type'
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZI_IE_TYPE', element: 'text' },useForValidation: true }]
      Type,
      @EndUserText.label: 'Item'
      //    @Consumption.valueHelpDefinition: [{ entity: { name: 'I_ProductStdVH', element: 'Product' },
      //    additionalBinding: [ { localElement: 'Maktx', element: '_Text'} ] } ]
      Matnr,
      @EndUserText.label: 'Item Description'
      Maktx,
      @EndUserText.label: 'Quantity'
      Quatity,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_UnitOfMeasureStdVH', element: 'UnitOfMeasure' } }]
      @EndUserText.label: 'Unit of Measurement'
      Baseunit,
      @EndUserText.label: 'HSN Code'
      HsnCode,
      @EndUserText.label: 'Import Item Duty Saved'
      @Semantics.amount.currencyCode : 'DutySavedCurr'
      DutySaved,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CurrencyStdVH', element: 'Currency' } }]
      @EndUserText.label: 'Import Item Duty Saved Currency'
      DutySavedCurr,
      @EndUserText.label: 'Import Installation Certificate No'
      CertificateNo,
      @EndUserText.label: 'Import Installation Certificate Date'
      CertificateDate,
      @EndUserText.label: 'Remark'
      Remark2,
      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt,
      @EndUserText.label: 'Line Item'
      auto_number,
      @EndUserText.label: 'User Input'
      user_input_tetx,
      /* Associations */
      _EPCG_HEAD : redirected to parent ZC_EPCG_HEAD
}
