@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consuption View For EPCG Header'
@Metadata.allowExtensions: true
define root view entity ZC_EPCG_HEAD
  provider contract transactional_query
  as projection on zi_epcg_head
{
  key Id,
      @EndUserText.label: 'System No'
      SystemNo,
      @EndUserText.label: 'EPCG Licence File No'
      FileNo,
      @EndUserText.label: 'EPCG Licence No' //'LUT Bond No.'
      LicenceNo,
      @EndUserText.label: 'EPCG Licence Issue Date'
      IssueDate,
      @EndUserText.label: 'Import Validity Date'
      ImpValidity,
      @EndUserText.label: 'Export Validity Date'
      ExpValidity,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZC_PORTMASTER', element: 'text' } }]
      @EndUserText.label: 'Port of Registration'
      Port,
      @EndUserText.label: 'Licence Customs Notification No'
      Lcno,
      @EndUserText.label: 'Licence Customs Notification Date'
      LcDate,
      @EndUserText.label: 'Application CIF value'
      @Semantics.amount.currencyCode : 'CifCurr'
      CifValue,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CurrencyStdVH', element: 'Currency' } }]
      @EndUserText.label: 'Application CIF value Currency'
      CifCurr,
      @EndUserText.label: 'Application CIF value in INR'
      @Semantics.amount.currencyCode : 'InrCifCurr'
      InrCifAmnt,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CurrencyStdVH', element: 'Currency' } }]
      @EndUserText.label: 'Application CIF value Currency'
      InrCifCurr,
      @EndUserText.label: 'Exchange Rate for Import'
      ExRateImp,
      @EndUserText.label: 'Licence FOB value'
      @Semantics.amount.currencyCode : 'FobCurr'
      FobValue,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CurrencyStdVH', element: 'Currency' } }]
      @EndUserText.label: 'Licence FOB value Currency'
      FobCurr,
      @EndUserText.label: 'Licence FOB value in INR'
      @Semantics.amount.currencyCode : 'InrFobCurr'
      InrFobAmnt,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CurrencyStdVH', element: 'Currency' } }]
      @EndUserText.label: 'Licence FOB value Currency'
      InrFobCurr,
      @EndUserText.label: 'Exchange Rate for Export'
      ExRateExp,
      @EndUserText.label: 'Foreign Currency'
      ForeignCurr,
      @EndUserText.label: 'Import Item Amendment Value'
      @Semantics.amount.currencyCode : 'ImpAmendmentcurr'
      ImpAmendmentvalue,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CurrencyStdVH', element: 'Currency' } }]
      @EndUserText.label: 'Import Item Amendment Value Currency'
      ImpAmendmentcurr,
      @EndUserText.label: 'Import Item Amendment Value in INR'
      @Semantics.amount.currencyCode : 'ImpinrAmendmentcurr'
      ImpinrAmendmentvalue,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CurrencyStdVH', element: 'Currency' } }]
      @EndUserText.label: 'Import Item Amendment Value Currency'
      ImpinrAmendmentcurr,
      @EndUserText.label: 'Import Revalidation Date'
      ImpRevalidation,
      @EndUserText.label: 'Export Item Amendment Value'
      @Semantics.amount.currencyCode : 'ExpAmendmentcurr'
      ExpAmendmentvalue,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CurrencyStdVH', element: 'Currency' } }]
      @EndUserText.label: 'Export Item Amendment Value Currency'
      ExpAmendmentcurr,
      @EndUserText.label: 'Export Item Amendment Value in INR'
      @Semantics.amount.currencyCode : 'ExpinrAmendmentcurr'
      ExpinrAmendmentvalue,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CurrencyStdVH', element: 'Currency' } }]
      @EndUserText.label: 'Export Item Amendment Value Currency'
      ExpinrAmendmentcurr,
      @EndUserText.label: 'Export Revalidation Date'
      ExpRevalidation,
      @EndUserText.label: 'Duty Saved value'
      @Semantics.amount.currencyCode : 'DutySavedcurr'
      DutySavedvalue,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CurrencyStdVH', element: 'Currency' } }]
      @EndUserText.label: 'Duty Saved value Currency'
      DutySavedcurr,
      @EndUserText.label: 'LUT Bond No' //'Custom Bond No'
      BondNo,
      @EndUserText.label: 'Bond Date'
      BondDate,
      @EndUserText.label: 'Bond Value'
      @Semantics.amount.currencyCode : 'BondCurrency'
      BondValue,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CurrencyStdVH', element: 'Currency' } }]
      @EndUserText.label: 'Bond Value Currency'
      BondCurrency,
      @EndUserText.label: 'Custom Bank Guarantee No'
      BankGuaranteeNo,
      @EndUserText.label: 'Bank Guarantee Date'
      BankGuaranteeDate,
      @EndUserText.label: 'Bank Guarantee Value'
      @Semantics.amount.currencyCode : 'BankGuaranteeCurr'
      BankGuaranteeValue,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CurrencyStdVH', element: 'Currency' } }]
      @EndUserText.label: 'Bank Guarantee Value Currency'
      BankGuaranteeCurr,
      @EndUserText.label: 'Bank Guarantee %'
      BankGuaranteePer,

      //      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_Supplier', element: 'Supplier' },
      //      additionalBinding: [ { localElement: 'SuppManufacturersName', element: 'SupplierName'},
      //      { localElement: 'SuppManufacturersAddr', element: '_StandardAddress'}
      //      ] } ]
      @EndUserText.label: 'Supporting Manufacturers No'
      SuppManufacturersNo,

      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_Supplier', element: 'Supplier' } }]
      @EndUserText.label: 'Supporting Manufacturers Name'
      SuppManufacturersName,

      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_Supplier', element: 'Supplier' } }]
      @EndUserText.label: 'Supporting Manufacturers Name'
      SuppManufacturersName1,

      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_Supplier', element: 'Supplier' } }]
      @EndUserText.label: 'Supporting Manufacturers Name'
      SuppManufacturersName2,

      @EndUserText.label: 'Supporting Manufacturers Address'
      SuppManufacturersAddr,

      @EndUserText.label: 'Annual Average Export Performance'
      AvrExpPerformance,

      @EndUserText.label: 'Annual Average Export Performance Curr'
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CurrencyStdVH', element: 'Currency' } }]
      avrexpperformancecurr,

      @EndUserText.label: 'Status'
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZI_STATUS', element: 'text' },useForValidation: true }]
      Status,
      Criticality,
      @EndUserText.label: 'Remark'
      Remark1,
      @EndUserText.label: 'Available Epcg Balance'
      avl_balance,
      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt,
      @EndUserText.label: 'User Input'
      user_input_tetx,
      /* Associations */
      _EPCG_ITEM : redirected to composition child ZC_EPCG_ITEM

}
