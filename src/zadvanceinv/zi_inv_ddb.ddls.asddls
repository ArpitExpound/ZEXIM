@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'coo Projection View'
@Metadata.allowExtensions: true
define view entity zi_inv_ddb
  as projection on ZR_INV_DDB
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

      @UI.hidden: true
      @EndUserText.label: 'DDB Material'
      Matnr,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CurrencyStdVH', element: 'Currency' } }]
      @EndUserText.label: 'Invoice Currency'
      Invcurr,
      @Semantics.amount.currencyCode : 'invcurr'
      @EndUserText.label: 'Invoice Amount'
      Invamt,
      @EndUserText.label: 'DDB License Number'
      //    @Consumption.valueHelpDefinition: [{ entity: { name:'ZC_COO_FTA_HEAD', element: 'FtaCerNo'  } }]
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
      Advcurr,
      @Semantics.amount.currencyCode : 'advcurr'
      @EndUserText.label: 'FC FOB Amount'
      Advamt,
      @Semantics.amount.currencyCode : 'fobamt_curr'
      @EndUserText.label: 'INR FOB Amount'      
      fobamt,
      @EndUserText.label: 'INR FOB Currency'      
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CurrencyStdVH', element: 'Currency' } }]      
      fobamt_curr,
      
      @EndUserText.label: 'DDB Rate'
      ddb_rate,
      @Semantics.amount.currencyCode : 'ddb_valc'
      @EndUserText.label: 'DDB value'
      ddb_value,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CurrencyStdVH', element: 'Currency' } }]
      @EndUserText.label: 'DDB value Currency'
      ddb_valc,      
      
      
      
      /* Associations */
      _ADV_HEAD : redirected to parent zi_advlicinv_head
}
