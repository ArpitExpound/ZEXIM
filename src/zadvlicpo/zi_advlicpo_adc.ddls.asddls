@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Adv. License Projection View'
@Metadata.allowExtensions: true
define view entity zi_advlicpo_adc
  as projection on ZR_ADVLICPO_ADC
{
  key Itemid,
  key purchaseorder as purchaseorder,
  key purchaseorderitem,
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
      @EndUserText.label: 'Advance License No'
      @Consumption.valueHelpDefinition: [{ entity: { name:'ZC_ADVLIC_VH1', element: 'AdvNo'  },
      additionalBinding: [
          { localElement: 'material2', element: 'Matnr' } ] }]
      AdvNo,
      @EndUserText.label: 'Material No'
      material2,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_UnitOfMeasureStdVH', element: 'UnitOfMeasure' } }]
      @EndUserText.label: 'Advance License Unit'
      Advunit,
      @Semantics.quantity.unitOfMeasure : 'advunit'
      @EndUserText.label: 'Advance License Quantity'
      Advqty,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CurrencyStdVH', element: 'Currency' } }]
      @EndUserText.label: 'Advance License Currency'
      Advcurr,
      @Semantics.amount.currencyCode : 'advcurr'
      @EndUserText.label: 'Advance License Amount INR'
      Advamt,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CurrencyStdVH', element: 'Currency' } }]
      @EndUserText.label: 'Advance License Currency'
      Advcurr_usd,
      @Semantics.amount.currencyCode : 'advcurr_usd'
      @EndUserText.label: 'Advance License Amount USD'
      advamt_usd,



      /* Associations */
      _ADV_HEAD : redirected to parent zi_advlicpo_head
}
