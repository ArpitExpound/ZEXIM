@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Adv License Item Projection View'
@Metadata.allowExtensions: true

define view entity zC_advlic_ITEMN
  as projection on zI_advlic_ITEMN
{

  key Itemid,
      Headid,
      @EndUserText.label: 'Import Item'
      Impitem,
      @Consumption.valueHelpDefinition: [{ entity: { name:'ZI_CATEGORY',
                                           element: 'value_low'  } }]
      @EndUserText.label: 'Category'
      zcategory, //Added by rutikk 27.01.2025

      //   @Consumption.valueHelpDefinition: [{ entity: { name: 'I_ProductStdVH', element: 'Product' } }]
      @ObjectModel.text.element: [ 'ProductName' ]
      @EndUserText.label: 'Material'
      matnr,
      @EndUserText.label: 'Licence Sr. No. '
      ImpitemLicno,
      @EndUserText.label: 'UOM'
      @Consumption.valueHelpDefinition: [{ entity: { name:'I_UnitOfMeasure', element: 'UnitOfMeasure'  } }]
      Ibaseunit,
      @EndUserText.label: 'Quantity '
      @Semantics.quantity.unitOfMeasure : 'ibaseunit'
      Iquatity,

      //@Consumption.valueHelpDefinition: [{ entity: { name:'I_AE_CnsmpnTaxCtrlCode', element: 'ConsumptionTaxCtrlCode'   } }]
      @EndUserText.label: 'HSN Code'
      IhnsCode,

      //@Consumption.valueHelpDefinition: [{ entity: { name:'I_AE_CnsmpnTaxCtrlCode', element: 'ConsumptionTaxCtrlCode'  } }]
      @EndUserText.label: 'HSN Description'
      ihns_desc,

      @Consumption.valueHelpDefinition: [{ entity: { name:'I_Currency', element: 'Currency'  } }]
      @EndUserText.label: 'Value in Foreign Currency'
      ImpCurr,
      @EndUserText.label: 'Value'
      @Semantics.amount.currencyCode : 'ImpCurr'
      ImpAmount,
      //Added by rutikk 27.01.2025
      @Consumption.valueHelpDefinition: [{ entity: { name:'I_Currency', element: 'Currency'  } }]
      @EndUserText.label: 'Value in INR Currency'
      impinr_curr,
      @EndUserText.label: 'Value INR'
      @Semantics.amount.currencyCode : 'impinr_curr'
      impinr_amount,
      //EOC by rutikk 27.01.2025
      @Consumption.valueHelpDefinition: [{ entity: { name:'I_Currency', element: 'Currency'  } }]
      @EndUserText.label: 'Amendment Foreign Currency'
      ImpamdCurr,
      @EndUserText.label: 'Amendment Value'
      @Semantics.amount.currencyCode : 'ImpamdCurr'
      ImpamdAmount,
      //Added by rutikk 27.01.2025
      @Consumption.valueHelpDefinition: [{ entity: { name:'I_Currency', element: 'Currency'  } }]
      @EndUserText.label: 'Amendment INR Currency'
      impinramd_curr,
      @EndUserText.label: 'Amendment Value in INR'
      @Semantics.amount.currencyCode : 'impinramd_curr'
      impinramd_amount,
      //EOC by rutikk 27.01.2025
      //      @EndUserText.label: 'Export Item'
      //      Expitem,
      //      @EndUserText.label: 'Export Item Licence Sr. No. '
      //      ExpitemLicno,
      //      @Consumption.valueHelpDefinition: [{ entity: { name:'I_UnitOfMeasure', element: 'UnitOfMeasure'  } }]
      //      @EndUserText.label: 'Export UOM'
      //      Ebaseunit,
      //      @EndUserText.label: 'Export Item Quantity'
      //      @Semantics.quantity.unitOfMeasure : 'ibaseunit'
      //      Equatity,
      //      @Consumption.valueHelpDefinition: [{ entity: { name:'I_AE_CnsmpnTaxCtrlCode', element: 'ConsumptionTaxCtrlCode'  } }]
      //      @EndUserText.label: 'Export HSN Code'
      //      EhnsCode,
      //      @Consumption.valueHelpDefinition: [{ entity: { name:'I_Currency', element: 'Currency'  } }]
      //      @EndUserText.label: 'Export Item Foreign Currency'
      //      EmpCurr,
      //      @Semantics.amount.currencyCode : 'EmpCurr'
      //      @EndUserText.label: 'Export Item value in INR'
      //      EmpAmount,
      //      @Consumption.valueHelpDefinition: [{ entity: { name:'I_Currency', element: 'Currency'  } }]
      //      @EndUserText.label: 'Export Item Amendment Foreign Currency'
      //      EmpamdCurr,
      //      @EndUserText.label: 'Export Item Amendment Value in INR'
      //      @Semantics.amount.currencyCode : 'EmpamdCurr'
      //      EmpamdAmount,
      @EndUserText.label: 'Remark-2'
      Remark2,
      @Semantics.text: true
      ProductName,
      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt,
      /* Associations */
      _ADV_HEAD : redirected to parent zc_advlic_headn

}
