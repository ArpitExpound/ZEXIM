@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'coo Projection View'
@Metadata.allowExtensions: true
define view entity zi_inv_adc
  as projection on ZR_INV_ADC
{
  key Itemid,
  key invoiceno   as InvoiceNo,
  key invoiceitem as InvoiceItem,
      Headid,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_UnitOfMeasureStdVH', element: 'UnitOfMeasure' } }]
      @EndUserText.label: 'Invoice Unit'
      Invunit,
      @Semantics.quantity.unitOfMeasure : 'invunit'
      @EndUserText.label: 'Net Weight'            
      Invqty,
      @EndUserText.label: 'Advance License Material'
      Matnr1,   ///Matnr
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CurrencyStdVH', element: 'Currency' } }]
      @EndUserText.label: 'Invoice Currency'
      Invcurr,
      @Semantics.amount.currencyCode : 'invcurr'
      @EndUserText.label: 'Invoice Amount'  
      Invamt,
      @EndUserText.label: 'Advance License No'
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZC_ADVLIC_INV_SH', element: 'AdvNo' } ,
      additionalBinding: [
      { localElement: 'Matnr1',      element: 'Matnr'} ] 
//      { localElement: 'Advunit',    element: 'Ibaseunit'},
//      { localElement: 'Advqty',     element: 'Iquatity'},
//      { localElement: 'Advamt',     element: 'ImpinrAmount'},
//      { localElement: 'Advcurr',    element: 'ImpinrCurr'},
//      { localElement: 'InvCurrFc',  element: 'ImpCurr'},
//      { localElement: 'InvAmtfc',   element: 'ImpAmount'}
       } ]
      AdvNo,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_UnitOfMeasureStdVH', element: 'UnitOfMeasure' } }]
      @EndUserText.label: 'Advance License Unit'
      Advunit,
      @Semantics.quantity.unitOfMeasure : 'advunit'
      @EndUserText.label: 'Advance License Debit Quantity'
      Advqty,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CurrencyStdVH', element: 'Currency' } }]
      @EndUserText.label: 'Advance License Currency'
      Advcurr,
      @Semantics.amount.currencyCode : 'advcurr' 
//      @EndUserText.label: 'Advance License Debit Amount' // Commented HC 01.07.2025
      @EndUserText.label: 'FOB Value in INR'         // Added HC 01.07.2025
      Advamt,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CurrencyStdVH', element: 'Currency' } }]
      @EndUserText.label: 'Advance License FC Currency'
      InvCurrFc,
      @Semantics.amount.currencyCode : 'InvCurrFc'
//      @EndUserText.label: 'Advance License Debit FC Amount' // Commented HC 01.07.2025
      @EndUserText.label: 'FOB Value in FC'         // Added HC 01.07.2025
      InvAmtfc,
      /* Associations */
      _ADV_HEAD : redirected to parent zi_advlicinv_head
}
