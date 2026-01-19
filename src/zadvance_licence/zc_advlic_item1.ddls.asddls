@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption View for Advance Licence Item'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZC_advlic_ITEM1
  as projection on zI_advlic_ITEM1
{

  key Itemid,
      Headid,
      @EndUserText.label: 'Import Item'
      Impitem,
      @Consumption.valueHelpDefinition: [{ entity: { name:'ZI_CATEGORY',
                                           element: 'value_low'  } }]
      @EndUserText.label: 'Category'
      zcategory, //Added by rutikk 27.01.2025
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

      @Consumption.valueHelpDefinition: [{ entity: { name:'I_AE_CnsmpnTaxCtrlCode', element: 'ConsumptionTaxCtrlCode'   } }]
      @EndUserText.label: 'HSN Code'
      IhnsCode,

      @EndUserText.label: 'HSN Description'
      ihns_desc,

      @Consumption.valueHelpDefinition: [{ entity: { name:'I_Currency', element: 'Currency'  } }]
      @EndUserText.label: 'Value in Foreign Currency'
      ImpCurr,
      @EndUserText.label: 'Value'
      @Semantics.amount.currencyCode : 'ImpCurr'
      ImpAmount,

      @Consumption.valueHelpDefinition: [{ entity: { name:'I_Currency', element: 'Currency'  } }]
      @EndUserText.label: 'Value in INR Currency'
      impinr_curr,
      @EndUserText.label: 'Value INR'
      @Semantics.amount.currencyCode : 'impinr_curr'
      impinr_amount,

      @Consumption.valueHelpDefinition: [{ entity: { name:'I_Currency', element: 'Currency'  } }]
      @EndUserText.label: 'Amendment Foreign Currency'
      ImpamdCurr,
      @EndUserText.label: 'Amendment Value'
      @Semantics.amount.currencyCode : 'ImpamdCurr'
      ImpamdAmount,

      @Consumption.valueHelpDefinition: [{ entity: { name:'I_Currency', element: 'Currency'  } }]
      @EndUserText.label: 'Amendment INR Currency'
      impinramd_curr,
      @EndUserText.label: 'Amendment Value in INR'
      @Semantics.amount.currencyCode : 'impinramd_curr'
      impinramd_amount,
      @EndUserText.label: 'Exempted Material Ratio'
      exem_material_r,
      @EndUserText.label: 'Remark-2'
      Remark2,
      @Semantics.text: true
      //ProductName,
      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt,
      @EndUserText.label: 'User Input'
      user_input,
      @EndUserText.label: 'Line Item'
      auto_number,

      /* Associations */
      _ADV_HEAD : redirected to parent zc_advlic_head1

}
