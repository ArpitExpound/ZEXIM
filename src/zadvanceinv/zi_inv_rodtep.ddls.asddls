@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'coo Projection View'
@Metadata.allowExtensions: true
define view entity zi_inv_rodtep
  as projection on ZR_INV_RODTEP
{
  key Itemid,
  key invoiceno   as InvoiceNo,
  key invoiceitem as InvoiceItem,
      Headid,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_UnitOfMeasureStdVH', element: 'UnitOfMeasure' } }]
      @EndUserText.label: 'Invoice Unit'
      Invunit,
      @Semantics.quantity.unitOfMeasure : 'invunit'
      @EndUserText.label: 'Invoice Quantity'
      Invqty,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CurrencyStdVH', element: 'Currency' } }]
      @EndUserText.label: 'Invoice Currency'
      Invcurr,
      @Semantics.amount.currencyCode : 'invcurr'
      @EndUserText.label: 'Invoice Amount'
      Invamt,
      @EndUserText.label: 'RodTep License No'
      //    @Consumption.valueHelpDefinition: [{ entity: { name:'ZC_RODTEP_HEADER', element: 'RodtepEcsno'  } }] // Commented by tm on 24/02/2025

      @Consumption.valueHelpDefinition: [{ entity: { name:'zc_rodtep_vh', element: 'RodtepEcsno'  } }] // added by tm  on 24/02/2025

      AdvNo,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_UnitOfMeasureStdVH', element: 'UnitOfMeasure' } }]
      @EndUserText.label: 'Unit'
      Advunit,
      @Semantics.quantity.unitOfMeasure : 'advunit'
      @EndUserText.label: 'Quantity'
      Advqty,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CurrencyStdVH', element: 'Currency' } }]
      @EndUserText.label: 'Currency'
      Advcurr,
      @Semantics.amount.currencyCode : 'advcurr'
      @EndUserText.label: 'FC FOB Amount'
      Advamt,

      @EndUserText.label: 'Rodtep Issue date'
      rodtep_issuedt,
      @EndUserText.label: 'Rodtep Rate'
      roadtep_rate,
      @Semantics.amount.currencyCode : 'roadtep_valc'
      @EndUserText.label: 'Rodtep value'
      roadtep_value,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CurrencyStdVH', element: 'Currency' } }]
      @EndUserText.label: 'Rodtep value Currency'
      roadtep_valc,
      @Semantics.amount.currencyCode : 'roadtep_inrcur'
      @EndUserText.label: 'INR FOB Amount'      
      roadtep_inramt,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CurrencyStdVH', element: 'Currency' } }]
      @EndUserText.label: 'INR FOB Currency'      
      roadtep_inrcur,

      /* Associations */
      _ADV_HEAD : redirected to parent zi_advlicinv_head
}
