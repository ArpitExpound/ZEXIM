@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption View for coo fta'
@Metadata.allowExtensions: true

define root view entity ZC_COO_FTA_HEAD
  provider contract transactional_query
  as projection on zi_coo_fta_head
{

  key Id,
      @EndUserText.label: 'System No'
      SystemNo,
      @EndUserText.label: 'FTA Certificate No'
      FtaCerNo,
      @EndUserText.label: 'FTA Certificate Date'
      FtaCerDat,

      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_Supplier', element: 'Supplier' },
      additionalBinding: [{ localElement: 'SuppName', element: 'SupplierName'},{ localElement: 'SuppCountry', element: 'Country'} ] }]
      @EndUserText.label: 'Supplier Code'
      SuppCode,

      //      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_Supplier', element: 'SupplierName' },
      //             additionalBinding: [{ localElement: 'SuppCountry', element: 'Country'} ] }]
      @EndUserText.label: 'Supplier Name'
      SuppName,

      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_Supplier', element: 'Country' } }]
      @EndUserText.label: 'Supplier Country'
      SuppCountry,

      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_Customer', element: 'Customer' },
      additionalBinding: [{ localElement: 'CustName',element: 'CustomerName' },{ localElement: 'CustCountry',element: 'Country' }] }]
   
      @EndUserText.label: 'Customer Code'
      CustCode,

      //      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_Customer', element: 'CustomerName' },
//            additionalBinding: [{ localElement: 'CustCountry',element: 'County' }] }]
      @EndUserText.label: 'Customer Name'
      CustName,
      
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_Customer', element: 'Country' } }]
      @EndUserText.label: 'Customer Country'
      CustCountry,
      
      @EndUserText.label: 'Duty saved in INR'
      @Semantics.amount.currencyCode : 'DutySaveCurr'
      DutySaveInr,
      
      @EndUserText.label: 'Duty saved in Currency'
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CurrencyStdVH', element: 'Currency' } }]
      DutySaveCurr,
      @EndUserText.label: 'Duty saved in %'
      DutySavePer,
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
      @EndUserText.label: 'Available Balance'      
      AVL_BAL,
      /* Associations */
      coo_fta_item : redirected to composition child ZC_COO_FTA_ITEM


}
