@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'coo Projection View'
@Metadata.allowExtensions: true
define view entity zi_inv_coo
  as projection on ZR_INV_COO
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
      @EndUserText.label: 'COO FTA Material'
//      @UI.hidden: true
      Matnr,

      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CurrencyStdVH', element: 'Currency' } }]
      @EndUserText.label: 'Invoice Currency'
      Invcurr,
      @Semantics.amount.currencyCode : 'invcurr'
      @EndUserText.label: 'Invoice Amount'
      Invamt,
      @EndUserText.label: 'COO FTA License No'
      //      @Consumption.valueHelpDefinition: [{ entity: { name:'ZC_INVCOO_SH', element: 'fta_cer_no'  } }]
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZC_INVCOO_SH', element: 'fta_cer_no' },
      additionalBinding: [
      { localElement: 'Matnr',      element: 'Matnr'},
      { localElement: 'Advunit',    element: 'ibaseunit'},
      { localElement: 'Advqty',     element: 'iquatity'}
      //    { localElement: 'Advamt',     element: 'ImpinrAmount'},
      //    { localElement: 'Advcurr',    element: 'ImpinrCurr'}
      //    { localElement: 'InvCurrFc',  element: 'ImpCurr'},
      //    { localElement: 'InvAmtfc',   element: 'ImpAmount'}
      ] } ]
      AdvNo,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_UnitOfMeasureStdVH', element: 'UnitOfMeasure' } }]
      @EndUserText.label: 'Unit'
      @UI.hidden: true
      Advunit,
      @Semantics.quantity.unitOfMeasure : 'advunit'
      @EndUserText.label: 'Quantity'
      @UI.hidden: true
      Advqty,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CurrencyStdVH', element: 'Currency' } }]
      @EndUserText.label: 'Currency'
      @UI.hidden: true
      Advcurr,
      @Semantics.amount.currencyCode : 'advcurr'
      @EndUserText.label: 'Amount'
      @UI.hidden: true
      Advamt,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_Country', element: 'Country' } }]      
      @EndUserText.label: 'Country'
      country,
      /* Associations */
      _ADV_HEAD : redirected to parent zi_advlicinv_head
}
