@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Adv License Header Projection View'
@Metadata.allowExtensions: true
define root view entity zc_advlic_head
  provider contract transactional_query
  as projection on zI_advlic_head
  association [0..*] to ZI_STATUS as _StatusValurHelp on $projection.Status = _StatusValurHelp.value_low
  
{
  key Headid,
      //      @Consumption.valueHelpDefinition: [{ entity: { name:'ZI_CATEGORY',
      //                                           element: 'value_low'  } }]
      //      @EndUserText.label: 'Category'
      //      Zcategory,  //Commented by rutikk 27.01.2025

      @EndUserText.label: 'System No'
      SystemNo,

      @EndUserText.label: 'Advance Licence File No'
      FileNo,

      @EndUserText.label:  'Advance Licence No'   // "'LUT Bond No.'
      AdvNo,

      @EndUserText.label: 'Advance Licence Issue Date '
      AdvDate,

      @EndUserText.label: 'Import Validity Date' //
      ImpDate,

      @EndUserText.label: 'Export Validity Date' //
      ExpDate,

      @EndUserText.label: 'Port of Registration'
      //@Consumption.valueHelpDefinition: [{ entity: { name:'ZI_PORTMAINTAIN', element: 'zport' } }]
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZC_PORTMASTER', element: 'text' } }]      
      Por,

      @EndUserText.label: 'Licence Customs Notification No.'
      lcno_no,

      @EndUserText.label: 'Licence Customs Notification Date'
      LcnoDate,

      @EndUserText.label: 'Licence Issue date' //'Licence Customs Date'
      LcDate,

      @Consumption.valueHelpDefinition: [{ entity: { name:'I_Currency', element: 'Currency'  } }]
      @EndUserText.label: 'Licence CIF value in Foreign Currency'
      LcifCurr,

      @EndUserText.label: 'Licence CIF Value'
      @Consumption.valueHelpDefinition: [{ entity: { name:'I_Currency', element: 'Currency'  } }]
      @Semantics.amount.currencyCode : 'LcifCurr'
      
      LcifAmount,

      //Added by rutikk 27.01.2025
      @Consumption.valueHelpDefinition: [{ entity: { name:'I_Currency', element: 'Currency'  } }]
      @EndUserText.label: 'Licence CIF value in Indian Currency'
      inrcif_curr,

      @EndUserText.label: 'Licence CIF Value in INR'
      @Semantics.amount.currencyCode : 'inrcif_curr'
      inrcif_amount,
      //EOC by rutikk 27.01.2025

      @EndUserText.label: 'Exchange Rate for Import' //
      ExrImp,

      @EndUserText.label: 'Exchange Rate for Export' //
      ExrExp,

      @Consumption.valueHelpDefinition: [{ entity: { name:'I_Currency', element: 'Currency'  } }]
      @EndUserText.label: 'Licence FOB value in Foreign Currency'
      LfvfCurr,

      @EndUserText.label: 'Licence FOB Value'
      @Semantics.amount.currencyCode : 'LfvfCurr'
      LfvfAmount,

      //Added by rutikk 27.01.2025
      @Consumption.valueHelpDefinition: [{ entity: { name:'I_Currency', element: 'Currency'  } }]
      @EndUserText.label: 'Licence FOB value in Indian Currency'
      inrfvf_curr,

      @EndUserText.label: 'Licence FOB Value in INR'
      @Semantics.amount.currencyCode : 'inrfvf_curr'
      inrfvf_amount,

      //     @EndUserText.label: 'Foreign Currency' //
      //     for_curr,
      //EOC by rutikk 27.01.2025

      //      @EndUserText.label: 'Exchange Rate for Export' //
      //      ExrExp,
      //      @Consumption.valueHelpDefinition: [{ entity: { name:'I_Currency', element: 'Currency'  } }]
      //      @EndUserText.label: 'Foreign Currency'
      //      ForCurr,
      @EndUserText.label: 'SION No.'
      SionNo,
      @EndUserText.label: 'Import Revalidation Date' //
      ImpReDate,

      @EndUserText.label: 'Export Revalidation Date' //
      ExpReDate,

      @EndUserText.label: 'Value Addition'
      ValAdd,
      @Consumption.valueHelpDefinition: [{ entity: { name:'I_Currency', element: 'Currency'  } }]
      @EndUserText.label: 'Duty Saved Curr'
      DsCurr,
      @EndUserText.label: 'Duty Saved Value'
      @Semantics.amount.currencyCode : 'DsCurr'
      DsVal,
      @EndUserText.label: 'Duty Saved value %'
      DsPer,
      @EndUserText.label: 'LUT Bond No.' //'Custom Bond No.'
      BondNo,
      @EndUserText.label: 'Bond Date'
      BondDate,
      @Semantics.amount.currencyCode : 'BondCurrency'
      @EndUserText.label: 'Bond Value'
      BondAmount,
      @Consumption.valueHelpDefinition: [{ entity: { name:'I_Currency', element: 'Currency'  } }]
      @EndUserText.label: 'Bond Curr'
      BondCurrency,
      @EndUserText.label: 'Custom Bank Guarantee No.'
      BgNo,
      @EndUserText.label: 'Bank Guarantee Date'
      BgDate,
      @Consumption.valueHelpDefinition: [{ entity: { name:'I_Currency', element: 'Currency'  } }]
      @EndUserText.label: 'Bank Guarantee Currency'
      BgCurr,
      @EndUserText.label: 'Bank Guarantee Value'
      @Semantics.amount.currencyCode : 'BgCurr'
      BgAmount,
      @EndUserText.label: 'Bank Guarantee %'
      BgPer,

      @Consumption.valueHelpDefinition: [{ entity: { name:'I_Supplier', element: 'Supplier'  } }]
      @EndUserText.label: 'Supporting Manufacturers Name'
      manf_name,

      @Consumption.valueHelpDefinition: [{ entity: { name:'I_Supplier', element: 'Supplier'  } }]
      @EndUserText.label: 'Supporting Manufacturers Name'
      manf_name1,

      @Consumption.valueHelpDefinition: [{ entity: { name:'I_Supplier', element: 'Supplier'  } }]
      @EndUserText.label: 'Supporting Manufacturers Name'
      manf_name2,

      @EndUserText.label: 'Supporting Manufacturers Address'
      SumAdd,

      @Consumption.valueHelpDefinition: [{ entity: { name:'ZI_STATUS',
                                           element: 'value_low'  } }]


      @EndUserText.label: 'Status'
      Status,
      Criticality,
      @EndUserText.label: 'Remark-1'
      Remark1,
      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt,
      @EndUserText.label: 'Available Adv Balance'
      advbal,
      /* Associations */
      _ADV_ITEM : redirected to composition child zC_advlic_ITEM


}
